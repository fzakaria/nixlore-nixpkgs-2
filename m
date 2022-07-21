From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: init at 1.0.5
Date: Thu, 21 Jul 2022 21:48:23 +0000
Message-ID: <182358.rc927128922@nixpkgs.nixlore.dev>
In-Reply-To: <182358.rc927123518@nixpkgs.nixlore.dev>
References: <182358@nixpkgs.nixlore.dev> <182358.rc927123518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182358#discussion_r927128922
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, rustPlatform
> +}:
> +
> +let
> +  pname = "kanata";
> +  version = "1.0.5";
> +in
> +rustPlatform.buildRustPackage {

The reasoning for me is the same as the above. Yes, `rec` can be bad, but in a scope of a 30 LOC module it's not a big deal IMO.
