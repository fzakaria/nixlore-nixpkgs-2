From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsocket: init at 1.4.29
Date: Sat, 03 Dec 2022 06:46:56 +0000
Message-ID: <120695.rc1038739798@nixpkgs.nixlore.dev>
In-Reply-To: <120695.rc620017663@nixpkgs.nixlore.dev>
References: <120695@nixpkgs.nixlore.dev> <120695.rc620017663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120695#discussion_r1038739798
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gsocket/default.nix b/pkgs/tools/networking/gsocket/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ autoreconfHook openssl ];
> +  dontDisableStatic = true;
> +
> +  meta = with lib; {
> +    description = "Connect like there is no firewall, securely";
> +    homepage = "https://www.gsocket.io";
> +    license = licenses.bsd2;
> +    platforms = platforms.unix;

not exactly my wheelhouse, but I can fall on that grenade
```suggestion
    platforms = platforms.unix;
    maintainers = with maintainers; [ urandom ];
```
