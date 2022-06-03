From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.alsa, ocamlPackages.gstreamer, ocamlPackages.portaudio, ocamlPackages.pulseaudio: init
Date: Fri, 03 Jun 2022 20:13:20 +0000
Message-ID: <176142.rc889312894@nixpkgs.nixlore.dev>
In-Reply-To: <176142.patch.41765607dd84@nixpkgs.nixlore.dev>
References: <176142@nixpkgs.nixlore.dev> <176142.patch.41765607dd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176142#discussion_r889312894
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alsa/default.nix b/pkgs/development/ocaml-modules/alsa/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "alsa";
> +  version = "0.3.0";
> +
> +  useDune2 = true;
> +
> +  minimumOCamlVersion = "4.02";

```suggestion
  minimalOCamlVersion = "4.02";
```

The `useDune2` attribute is no longer necessary.
