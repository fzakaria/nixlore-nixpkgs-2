From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pekwm: add changelog
Date: Sun, 29 Jan 2023 18:54:09 +0000
Message-ID: <213382.rc1090033727@nixpkgs.nixlore.dev>
In-Reply-To: <213382.patch.aaafff21756e@nixpkgs.nixlore.dev>
References: <213382@nixpkgs.nixlore.dev> <213382.patch.aaafff21756e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213382#discussion_r1090033727
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pekwm/default.nix b/pkgs/applications/window-managers/pekwm/default.nix
> @@ -65,8 +65,9 @@ stdenv.mkDerivation rec {
> [...]
>        - Chainable Keygrabber, usability for everyone.
>      '';
> -    license = licenses.gpl2Plus;
> -    maintainers = [ maintainers.AndersonTorres ];
> +    changelog = "https://raw.githubusercontent.com/pekwm/pekwm/release-${self.version}/NEWS.md";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [ lib.maintainers.AndersonTorres ];
>      platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
