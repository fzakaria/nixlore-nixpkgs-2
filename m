From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vhd2vl: fix build error
Date: Tue, 01 Jun 2021 05:27:37 +0000
Message-ID: <125133.rc642790925@nixpkgs.nixlore.dev>
In-Reply-To: <125133.patch.e7235d863c39@nixpkgs.nixlore.dev>
References: <125133@nixpkgs.nixlore.dev> <125133.patch.e7235d863c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125133#discussion_r642790925
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vhd2vl/default.nix b/pkgs/applications/science/electronics/vhd2vl/default.nix
> @@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      verilog
> +    which

Should be in `nativeBuildInputs`.
