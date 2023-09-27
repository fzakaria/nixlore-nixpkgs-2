From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: point doc link to current like all others
Date: Wed, 27 Sep 2023 13:38:47 +0000
Message-ID: <257504.c1737418731@nixpkgs.nixlore.dev>
In-Reply-To: <257504@nixpkgs.nixlore.dev>
References: <257504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257504#issuecomment-1737418731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn't necessarily match the configured postgres which could be quite common if stateVersion is a bit older. Also it probably would require to disable the build sandbox.

Also you probably meant to use ``lib.versions.major postgresql.version``.

So quite some complexity and pitfalls and I just wanted to fix that one link to match the others. If you feel strongly about this, you should probably open a PR on your own.
