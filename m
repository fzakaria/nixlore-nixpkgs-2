From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] indicator-sound-switcher: init at 2.3.6
Date: Sat, 25 Dec 2021 10:11:11 +0000
Message-ID: <147413.rc775127524@nixpkgs.nixlore.dev>
In-Reply-To: <147413.rc759563551@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev> <147413.rc759563551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413#discussion_r775127524
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    librsvg
> +    libayatana-appindicator-gtk3
> +    libpulseaudio
> +    keybinder3
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${libpulseaudio}/lib"

@bobvanderlinden Thanks a lot, I understand it much better and I have made the change now :smile:
