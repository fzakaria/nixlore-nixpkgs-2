From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] shuriken: init at 0.5.2
Date: Sat, 18 Feb 2023 11:43:25 +0000
Message-ID: <216837.rc1110986778@nixpkgs.nixlore.dev>
In-Reply-To: <216837.rc1110944812@nixpkgs.nixlore.dev>
References: <216837@nixpkgs.nixlore.dev> <216837.rc1110944812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216837#discussion_r1110986778
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/shuriken/default.nix b/pkgs/applications/audio/shuriken/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    echo yes | bash build
> +    INSTALL_ROOT=$out make install
> +    )
> +  '';
> +
> +  meta = with lib;
> +    {
> +      description = "Shuriken is an open source beat slicer which harnesses the power of aubio's onset detection algorithms and Rubber Band's time stretching capabilities. A simple Qt interface makes it easy to slice up drum loops, assign individual drum hits to MIDI keys, and change the tempo of loops in real-time. The JUCE library takes care of handling audio and MIDI behind the scenes.";

Thanks for taking a look @onny! I've fixed the descriptions in https://github.com/NixOS/nixpkgs/pull/216837/commits/0a73200ef70e5d3d865e61132d3666e044191995 and added to `all-packages.nix`. I don't understand the criteria for adding to qt5-packages, as I've found [things that say apps belong there](https://ryantm.github.io/nixpkgs/languages-frameworks/qt/#qt-application-all-packages-nix), but it looks a bit sparse on apps.
