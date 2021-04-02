From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-qt: init at v3.5
Date: Fri, 02 Apr 2021 15:44:34 +0000
Message-ID: <118261.rc606294552@nixpkgs.nixlore.dev>
In-Reply-To: <118261.patch.3a15e9609c9e@nixpkgs.nixlore.dev>
References: <118261@nixpkgs.nixlore.dev> <118261.patch.3a15e9609c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118261#discussion_r606294552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-qt/default.nix b/pkgs/applications/audio/spotify-qt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +   installFlags = [ "DESTDIR=$(out)" ];
> +
> +   meta = with lib; {
> +    description = "Lightweight unofficial Spotify client using Qt";
> +    homepage = "https://github.com/kraxarn/spotify-qt";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ kiyengar ];
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```
