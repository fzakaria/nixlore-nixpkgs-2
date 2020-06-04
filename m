From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Thu, 04 Jun 2020 19:24:56 +0000
Message-ID: <89408.rc435497572@nixpkgs.nixlore.dev>
In-Reply-To: <89408.rc435029507@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.rc435029507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r435497572
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +let
> +  pname = "libucl";
> +  version = "0.8.1";
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;

> not using it, makes it harder / impossible for automatic updates such as nix-update and https://github.com/ryantm/nixpkgs-update to do their job

Good point, I wasn't aware these tools had difficulty with that syntax. Alright, I'll use rec.
