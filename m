From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mmtc: init at 0.2.6
Date: Wed, 02 Dec 2020 20:35:49 +0000
Message-ID: <105702.rc534464326@nixpkgs.nixlore.dev>
In-Reply-To: <105702.patch.8775c44f4939@nixpkgs.nixlore.dev>
References: <105702@nixpkgs.nixlore.dev> <105702.patch.8775c44f4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105702#discussion_r534464326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cargoSha256 = "1g3512gi4z3hykr9f04rslm6aymk8lph6g851qwq0aip8jjqgz5h";
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "Minimal mpd terminal client that aims to be simple yet highly configurable";
> +    homepage = "https://github.com/figsoda/mmtc";
> +    license = licenses.mpl20;
> +    maintainers = [ ];

Missing maintainers and platforms.
