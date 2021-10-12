From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] toot: 0.27.0 -> 0.28.0
Date: Tue, 12 Oct 2021 12:58:15 +0000
Message-ID: <141354.rc727111487@nixpkgs.nixlore.dev>
In-Reply-To: <141354.patch.422941878dfd@nixpkgs.nixlore.dev>
References: <141354@nixpkgs.nixlore.dev> <141354.patch.422941878dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141354#discussion_r727111487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
> @@ -1,14 +1,14 @@
>  { lib, fetchFromGitHub, python3Packages }:
>  
>  python3Packages.buildPythonApplication rec {
> -  version = "0.27.0";
> -  name    = "toot-${version}";
> +  pname   = "toot";
> +  version = "0.28.0";

```suggestion
  pname = "toot";
  version = "0.28.0";
```
