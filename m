From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 5.5.1 -> 6.0.0
Date: Tue, 02 Jun 2020 21:56:11 +0000
Message-ID: <89216.rc434197702@nixpkgs.nixlore.dev>
In-Reply-To: <89216.patch.e1c3bbfdc844@nixpkgs.nixlore.dev>
References: <89216@nixpkgs.nixlore.dev> <89216.patch.e1c3bbfdc844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89216#discussion_r434197702
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/flacon/default.nix b/pkgs/applications/audio/flacon/default.nix
> @@ -21,12 +19,23 @@ stdenv.mkDerivation rec {
> [...]
> +        ]
> +      }"
>    '';
>  
>    meta = with stdenv.lib; {
> -    description = "Extracts audio tracks from an audio CD image to separate tracks.";
> +    description =
> +      "Extracts audio tracks from an audio CD image to separate tracks.";

```suggestion
      "Extracts audio tracks from an audio CD image to separate tracks";
```
