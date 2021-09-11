From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Sat, 11 Sep 2021 19:39:18 +0000
Message-ID: <136924.rc706661320@nixpkgs.nixlore.dev>
In-Reply-To: <136924.patch.7e48cc9be6a3@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.patch.7e48cc9be6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r706661320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
> @@ -1,68 +1,76 @@
> [...]
> +      Instant Messaging, File Transfers, Desktop Sharing and Presence.
> +    '';
>      platforms = platforms.linux;
> -    license = licenses.gpl3;
> -    maintainers = with maintainers; [ pSub ];
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ pSub chanley ];
> +    mainProgram = "blink";

```suggestion
```
mainProgram defaults to pname.
