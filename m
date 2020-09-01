From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: init at 2.2.53.1
Date: Tue, 01 Sep 2020 13:38:37 +0000
Message-ID: <96882.rc481144161@nixpkgs.nixlore.dev>
In-Reply-To: <96882.patch.041bf6e6ba37@nixpkgs.nixlore.dev>
References: <96882@nixpkgs.nixlore.dev> <96882.patch.041bf6e6ba37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96882#discussion_r481144161
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cp "$desktopItem"/share/applications/* "$out/share/applications/"
> +    '';
> +
> +    desktopItem = makeDesktopItem {
> +      name = appname;
> +      exec = "superslicer";
> +      icon = appname;
> +      comment = "G-code generator for 3D printers";

I would add add that it is a fork of prusa3d-slicer so it can be found when you search for that.

The same for description below.
