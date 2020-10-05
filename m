From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: init at 2.0
Date: Mon, 05 Oct 2020 08:16:39 +0000
Message-ID: <99572.rc499419754@nixpkgs.nixlore.dev>
In-Reply-To: <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
References: <99572@nixpkgs.nixlore.dev> <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99572#discussion_r499419754
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/tilem/default.nix b/pkgs/misc/emulators/tilem/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ glib gnome2.gtk libticonv libtifiles libticables libticalcs ];
> +  NIX_CFLAGS_COMPILE = [ "-lm" ];
> +  meta = with stdenv.lib; {
> +    homepage    = "http://lpg.ticalc.org/prj_tilem/";
> +    description = "Emulator and debugger for Texas Instruments Z80-based graphing calculators";
> +    license     = licenses.gpl3;

`gpl3` is legacy, please clarify either `gpl3Only` or `gpl3Plus`.
