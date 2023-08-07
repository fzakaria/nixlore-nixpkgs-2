From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: init at 1.0.3
Date: Mon, 07 Aug 2023 21:54:06 +0000
Message-ID: <247773.rc1286414163@nixpkgs.nixlore.dev>
In-Reply-To: <247773.patch.35b738907488@nixpkgs.nixlore.dev>
References: <247773@nixpkgs.nixlore.dev> <247773.patch.35b738907488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247773#discussion_r1286414163
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cloudcannon";
> +    repo = "pagefind";
> +    rev = "6de1deeeea03d15aaaad5ba318155e79b7b9db29";
> +    hash = "sha256-qaf9EDqckkHR0wvFSuc7iGaN3aBZO0eNHwTX8Zna5E4=";
> +  };
> +
> +  cargoHash = "sha256-WElWA6Q/TFue12c7jt6v/d8ddu4aJocDG8lbdhwABOc=";

I think we prefer using `cargoLock.lockFile` now, but that information might be outdated
