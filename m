From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nats-py: 2.1.2 -> 2.1.3
Date: Fri, 27 May 2022 15:30:59 +0000
Message-ID: <174958.rc883724254@nixpkgs.nixlore.dev>
In-Reply-To: <174958.patch.dfbfacd2c1c5@nixpkgs.nixlore.dev>
References: <174958@nixpkgs.nixlore.dev> <174958.patch.dfbfacd2c1c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174958#discussion_r883724254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nats-py/default.nix b/pkgs/development/python-modules/nats-py/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      owner = "nats-io";
>      repo = "nats.py";
>      rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
