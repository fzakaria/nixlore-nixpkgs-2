From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 04 Jun 2022 17:39:31 +0000
Message-ID: <175919.c1146657050@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1146657050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, I adapted my files, but it seems like it's not yet consistent across nixpkgs?

In theory it should be. Scripts use 4 spaces, though.

> I think that's a default? pythonImportsCheckPhase seems to be run for all packages in my builds.

It is run but you need to supply it with the module name to import. We couldn't automate that since it often differs from pname.
