From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Sun, 26 Dec 2021 12:20:34 +0000
Message-ID: <150488.rc775234999@nixpkgs.nixlore.dev>
In-Reply-To: <150488.patch.c42362918379@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev> <150488.patch.c42362918379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488#discussion_r775234999
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  dontFixup = true;
> +
> +  meta = with lib; {
> +    description = "A free and open source icon theme using the Nord color palette and based on WhiteSur and Numix Icon Theme";
> +    homepage = "https://github.com/alvatip/Nordzy-icon";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.linux;
```

There is a hash mismatch on darwin, check https://github.com/NixOS/nixpkgs/issues/39308 for more details.
