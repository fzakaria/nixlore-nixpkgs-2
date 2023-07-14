From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Fri, 14 Jul 2023 16:16:39 +0000
Message-ID: <242952.rc1263909678@nixpkgs.nixlore.dev>
In-Reply-To: <242952.patch.bb4172634d35@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.patch.bb4172634d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1263909678
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prophet/default.nix b/pkgs/development/python-modules/prophet/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  patches = [
> +    # TODO: remove when bumping version from 1.1.4
> +    (fetchpatch {
> +      url = "https://github.com/facebook/prophet/commit/374676500795aec9d5cbc7fe5f7a96bf00489809.patch";
> +      hash = "sha256-sfiQ2V3ZEF0WM9oM1FkL/fhZesQJ1i2EUPYJMdDA2UM=";
> +      relative = "python";
> +    })

Would you please explain what this patch does with a `name` or comment?
