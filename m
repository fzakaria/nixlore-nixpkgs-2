From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc68: init at unstable-2020-05-18
Date: Fri, 27 Nov 2020 19:58:59 +0000
Message-ID: <98006.rc531749743@nixpkgs.nixlore.dev>
In-Reply-To: <98006.patch.a35e790c96c6@nixpkgs.nixlore.dev>
References: <98006@nixpkgs.nixlore.dev> <98006.patch.a35e790c96c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98006#discussion_r531749743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sc68/default.nix b/pkgs/applications/audio/sc68/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ libao zlib curl ];
> +
> +  meta = with lib; {
> +    description = "Atari ST and Amiga music player";
> +    homepage    = "http://sc68.atari.org/project.html";
> +    license     = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    platforms   = with platforms; all;

```suggestion
    platforms   = with platforms.all;
```
