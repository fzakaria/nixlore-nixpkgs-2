From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlang-dfmt: init at 0.15.2
Date: Sun, 06 Jul 2025 17:44:57 +0000
Message-ID: <259614.rc2188491140@nixpkgs.nixlore.dev>
In-Reply-To: <259614.patch.8fb2a62f6ca0@nixpkgs.nixlore.dev>
References: <259614@nixpkgs.nixlore.dev> <259614.patch.8fb2a62f6ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259614#discussion_r2188491140
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dlang-dfmt/package.nix b/pkgs/by-name/dl/dlang-dfmt/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dlang-dfmt";
> +  version = "0.15.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "dlang-community";
> +    repo = "dfmt";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
