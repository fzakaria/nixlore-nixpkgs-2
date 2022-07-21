From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: init at 1.0.5
Date: Thu, 21 Jul 2022 23:02:55 +0000
Message-ID: <182358.rc927164452@nixpkgs.nixlore.dev>
In-Reply-To: <182358.rc927123518@nixpkgs.nixlore.dev>
References: <182358@nixpkgs.nixlore.dev> <182358.rc927123518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182358#discussion_r927164452
X-GitHub-Login: SuperSandro2000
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

> I don't like `rec`. See [nix.dev/anti-patterns/language](https://nix.dev/anti-patterns/language)

that link does not apply to nixpkgs packages but it is pretty much whatever. You treat extra lines of code for some bits in stack.
