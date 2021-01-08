From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subarulink: init at 0.3.11
Date: Fri, 08 Jan 2021 08:26:33 +0000
Message-ID: <108724.rc553804019@nixpkgs.nixlore.dev>
In-Reply-To: <108724.patch.67dbb62e4a5a@nixpkgs.nixlore.dev>
References: <108724@nixpkgs.nixlore.dev> <108724.patch.67dbb62e4a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108724#discussion_r553804019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subarulink/default.nix b/pkgs/development/python-modules/subarulink/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "subarulink";
> +  version = "0.3.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "G-Two/";

```suggestion
    owner = "G-Two";
```
