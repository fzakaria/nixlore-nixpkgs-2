From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libcs50: init at 11.0.2
Date: Thu, 01 Jun 2023 15:46:23 +0000
Message-ID: <234804.rc1213356583@nixpkgs.nixlore.dev>
In-Reply-To: <234804.patch.3c389546e505@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev> <234804.patch.3c389546e505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804#discussion_r1213356583
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libcs50";
> +  version = "11.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "cs50";
> +    repo = "libcs50";
> +    rev = "refs/tags/v${finalAttrs.version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
