From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Wed, 14 Dec 2022 20:36:11 +0000
Message-ID: <205478.rc1048949669@nixpkgs.nixlore.dev>
In-Reply-To: <205478.patch.9f345208434b@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev> <205478.patch.9f345208434b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#discussion_r1048949669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/russ/default.nix b/pkgs/applications/networking/feedreaders/russ/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "4648f52847b4f90f1c1eb367efccc143c4dca589";
> +    sha256 = "sha256-78LessfHj/RebxbGNARfzXBVmdGMKyPgtK3F7QCFfC8=";
> +  };
> +
> +  cargoSha256 = "sha256-H/lOUGAfSwh4ce06BbJf8tQcTg747hb5/cUzerBaflg=";
> +
> +  buildInputs = [
> +    libxcb

```suggestion
    xorg.libxcb
```
