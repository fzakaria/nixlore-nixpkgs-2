From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: init at 2.0
Date: Sun, 04 Oct 2020 18:21:43 +0000
Message-ID: <99572.rc499274155@nixpkgs.nixlore.dev>
In-Reply-To: <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
References: <99572@nixpkgs.nixlore.dev> <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99572#discussion_r499274155
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/tilem/default.nix b/pkgs/misc/emulators/tilem/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    sha256 = "1ba38xzhp3yf21ip3cgql6jzy49jc34sfnjsl4syxyrd81d269zw";
> +  };
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ glib gnome2.gtk libticonv libtifiles libticables libticalcs ];
> +  meta = with stdenv.lib; {
> +    homepage    = "http://lpg.ticalc.org/prj_tilem/";
> +    description = "Emulator and debugger for Texas Instruments Z80-based graphing calculators.
> +";

```suggestion
    description = "Emulator and debugger for Texas Instruments Z80-based graphing calculators";
```
https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
