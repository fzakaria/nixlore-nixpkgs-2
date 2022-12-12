From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libverto: init at 0.3.2
Date: Mon, 12 Dec 2022 14:36:59 +0000
Message-ID: <205778.rc1045905546@nixpkgs.nixlore.dev>
In-Reply-To: <205778.patch.179e20b4922a@nixpkgs.nixlore.dev>
References: <205778@nixpkgs.nixlore.dev> <205778.patch.179e20b4922a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205778#discussion_r1045905546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libverto/default.nix b/pkgs/development/libraries/libverto/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      useful to many applications who use loops that do not integrate with one
> +      another or which use home-grown loops. libverto provides a loop-neutral
> +      async api which allows the library to expose asynchronous interfaces and
> +      offload the choice of the main loop to the application.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```
