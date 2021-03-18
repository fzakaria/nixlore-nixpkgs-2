From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: init at 0.10.0
Date: Thu, 18 Mar 2021 19:08:32 +0000
Message-ID: <116751.rc597164651@nixpkgs.nixlore.dev>
In-Reply-To: <116751.patch.6c8687697322@nixpkgs.nixlore.dev>
References: <116751@nixpkgs.nixlore.dev> <116751.patch.6c8687697322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116751#discussion_r597164651
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trunk/default.nix b/pkgs/development/tools/trunk/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  cargoSha256 = "Qv7knTmNYtw0tbyWhFIV7tYkQiwFxcNPAeNiGCyeV8s=";
> +
> +  meta = with lib; {

Add license.
