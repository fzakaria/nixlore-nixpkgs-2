From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Wed, 15 Jan 2025 15:15:20 +0000
Message-ID: <195231.rc1916836285@nixpkgs.nixlore.dev>
In-Reply-To: <195231.patch.e52cc49453a4@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.patch.e52cc49453a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r1916836285
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  sourceRoot = "${finalAttrs.src.name}/desktop";
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      sourceRoot

We also need to pass the Argument to `pnpmDeps` according to [this](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#pnpm-javascript-pnpm)
