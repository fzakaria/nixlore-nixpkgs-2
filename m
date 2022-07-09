From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Sat, 09 Jul 2022 15:02:35 +0000
Message-ID: <180299.rc917277163@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r917277163
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    changelog = "https://github.com/Jarred-Sumner/bun/releases/tag/bun-v${version}";
> +    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    longDescription = ''
> +      All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
> +    '';
> +    license = with licenses; [
> +      mit #bun core

nit: align comments
