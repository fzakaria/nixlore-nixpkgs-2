From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusd: init at 1.8.0
Date: Sun, 04 May 2025 09:27:12 +0000
Message-ID: <167076.rc2072567405@nixpkgs.nixlore.dev>
In-Reply-To: <167076.patch.5fad4242cc4f@nixpkgs.nixlore.dev>
References: <167076@nixpkgs.nixlore.dev> <167076.patch.5fad4242cc4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167076#discussion_r2072567405
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tusd/package.nix b/pkgs/by-name/tu/tusd/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildGoModule rec {
> +  pname = "tusd";
> +  version = "2.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tus";
> +    repo = "tusd";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
