From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivictpp: init at 0.3.1
Date: Thu, 04 May 2023 14:39:25 +0000
Message-ID: <229909.rc1185118139@nixpkgs.nixlore.dev>
In-Reply-To: <229909.patch.d7a9402f63e4@nixpkgs.nixlore.dev>
References: <229909@nixpkgs.nixlore.dev> <229909.patch.d7a9402f63e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229909#discussion_r1185118139
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vivictpp/default.nix b/pkgs/applications/video/vivictpp/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    patchShebangs .
> +  '';
> +
> +  meta = with lib; {
> +    description = "An easy to use tool for subjective comparison of the visual quality of different encodings of the same video source";
> +    homepage = "https://github.com/vivictorg/vivictpp";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.unix;

This is a guess.

The [project's README](https://github.com/vivictorg/vivictpp#other-platforms) says

> Vivict++ is intended to be cross platform, so building on Windows or macOS should be possible. Testing and help would be appreciated.

I have no easy way of testing whether it builds/runs on darwin, or non-linux unix variants.
