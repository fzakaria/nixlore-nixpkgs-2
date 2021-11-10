From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development: rename name to pname&version part 3
Date: Wed, 10 Nov 2021 10:53:19 +0000
Message-ID: <145265.r802419491@nixpkgs.nixlore.dev>
In-Reply-To: <145265@nixpkgs.nixlore.dev>
References: <145265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145265#pullrequestreview-802419491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So many packages which still use builder.sh. They should be converted at some point, too.

I think we just want to target staging here because cmake and gmp and probably a few more cause a lot of rebuilds.
