From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uefi-run: init at 0.5.0
Date: Sun, 04 Sep 2022 15:27:24 +0000
Message-ID: <184200.rc962332109@nixpkgs.nixlore.dev>
In-Reply-To: <184200.patch.a77d7156c598@nixpkgs.nixlore.dev>
References: <184200@nixpkgs.nixlore.dev> <184200.patch.a77d7156c598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184200#discussion_r962332109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/uefi-run/default.nix b/pkgs/tools/virtualization/uefi-run/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Richard-W";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-fwzWdOinW/ECVI/65pPB1shxPdl2nZThAqlg8wlWg/g=";
> +    name = "${pname}-git-v${version}";

```suggestion
```
