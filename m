From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtransmission: init at 3.00
Date: Sat, 10 Apr 2021 14:47:41 +0000
Message-ID: <118998.rc611053655@nixpkgs.nixlore.dev>
In-Reply-To: <118998.patch.0666544982f4@nixpkgs.nixlore.dev>
References: <118998@nixpkgs.nixlore.dev> <118998.patch.0666544982f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118998#discussion_r611053655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtransmission/default.nix b/pkgs/development/libraries/libtransmission/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +        * Daemon ideal for servers, embedded systems, and headless use
> +        * All these can be remote controlled by Web and Terminal clients
> +        * Bluetack (PeerGuardian) blocklists with automatic updates
> +        * Full encryption, DHT, and PEX support
> +    '';
> +    homepage = "http://www.transmissionbt.com/";
> +    license = lib.licenses.gpl2; # parts are under MIT
> +    platforms = lib.platforms.unix;

```suggestion
    license = with licenses; [ gpl2 mit ];
    platforms = platforms.unix;
```

Also gpl2Only or gpl2Plus?
