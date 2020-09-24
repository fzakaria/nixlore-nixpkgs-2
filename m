From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: cleanup & test
Date: Thu, 24 Sep 2020 15:24:27 +0000
Message-ID: <97613.rc494408425@nixpkgs.nixlore.dev>
In-Reply-To: <97613.rc494023998@nixpkgs.nixlore.dev>
References: <97613@nixpkgs.nixlore.dev> <97613.rc494023998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97613#discussion_r494408425
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -29,11 +34,32 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
>    meta = with stdenv.lib; {
>      description = "Icarus Verilog compiler";
> -    repositories.git = "https://github.com/steveicarus/iverilog.git";
>      homepage = "http://iverilog.icarus.com/";
> -    license = licenses.lgpl21;
> +    license = licenses.lgpl21Plus;

Thanks for the catch, I guess I didn't look closely enough.
