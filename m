From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avell-unofficial-control-center: init at 1.0.4
Date: Mon, 31 May 2021 09:43:27 +0000
Message-ID: <124234.rc642361057@nixpkgs.nixlore.dev>
In-Reply-To: <124234.patch.ba6c23dcba12@nixpkgs.nixlore.dev>
References: <124234@nixpkgs.nixlore.dev> <124234.patch.ba6c23dcba12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124234#discussion_r642361057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avell-unofficial-control-center/default.nix b/pkgs/applications/misc/avell-unofficial-control-center/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "avell-unofficial-control-center";
> +  version = "1.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "rodgomesc";
> +    repo = "avell-unofficial-control-center";
> +    rev = "e32e243e31223682a95a719bc58141990eef35e6";

```suggestion
    # https://github.com/rodgomesc/avell-unofficial-control-center/issues/58
    rev = "e32e243e31223682a95a719bc58141990eef35e6";
```
