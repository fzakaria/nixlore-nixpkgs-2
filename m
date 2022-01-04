From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty-themes: init at unstable-2022-01-01
Date: Tue, 04 Jan 2022 19:31:02 +0000
Message-ID: <153505.rc778336164@nixpkgs.nixlore.dev>
In-Reply-To: <153505.r843929909@nixpkgs.nixlore.dev>
References: <153505@nixpkgs.nixlore.dev> <153505.r843929909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153505#discussion_r778336164
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty-themes/default.nix b/pkgs/applications/terminal-emulators/kitty-themes/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/kovidgoyal/kitty-themes";
> +    description = "Themes for the kitty terminal emulator";
> +    license = licenses.gpl3; # from debian/copyright
> +    platforms = platforms.darwin ++ platforms.linux;
> +    maintainers = with maintainers; [ tex rvolosatovs Luflosi ];

You should add yourself to this list and remove the three others.
