From: "wiltaylor" <wiltaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: Converted Bower docs from xml to md
Date: Sat, 28 Nov 2020 03:48:31 +0000
Message-ID: <105021.rc531830180@nixpkgs.nixlore.dev>
In-Reply-To: <105021.rc531011458@nixpkgs.nixlore.dev>
References: <105021@nixpkgs.nixlore.dev> <105021.rc531011458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105021#discussion_r531830180
X-GitHub-Login: wiltaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/bower.section.md b/doc/languages-frameworks/bower.section.md
> @@ -0,0 +1,119 @@
> [...]
> +
> +The function is implemented in [pkgs/development/bower-modules/generic/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/bower-modules/generic/default.nix).
> +
> +### Example buildBowerComponents {#ex-buildBowerComponents}
> +```nix
> +bowerComponents = buildBowerComponents {
> +  name = "my-web-app";
> +  generated = ./bower-packages.nix; <co xml:id="ex-buildBowerComponents-1" />

Updated to use inline docbook xml instead.
