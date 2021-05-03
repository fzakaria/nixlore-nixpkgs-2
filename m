From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Mon, 03 May 2021 09:02:13 +0000
Message-ID: <110454.rc624962836@nixpkgs.nixlore.dev>
In-Reply-To: <110454.patch.18ebebd35ed2@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev> <110454.patch.18ebebd35ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#discussion_r624962836
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    description = "Nostalgia bucklespring keyboard sound";
> +    longDescription = ''
> +      When built with libinput (wayland or bare console),
> +      users need to be in the input group to use this:
> +      `users.users.alice.extraGroups = [ "input" ];`
> +    '';
> +    homepage = "https://github.com/zevv/bucklespring";
> +    license = licenses.gpl2Plus;

The only indication of the license is the COPYING file at the root of the repo, which is the GPL2 text, thus this is gpl2Only (which is the most conservative interpretation). We can't assume gpl2Plus unless the author explicitly includes the "(at your option) any later version" in the text of the code.
