From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-wmbus: init at unstable-2022-05-07
Date: Sat, 18 Mar 2023 19:25:23 +0000
Message-ID: <221814.rc1141109499@nixpkgs.nixlore.dev>
In-Reply-To: <221814.rc1141048980@nixpkgs.nixlore.dev>
References: <221814@nixpkgs.nixlore.dev> <221814.rc1141048980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221814#discussion_r1141109499
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/rtl-wmbus/default.nix b/pkgs/applications/radio/rtl-wmbus/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Software defined receiver for Wireless M-Bus with RTL-SDR";
> +    homepage = "https://github.com/xaelsouth/rtl-wmbus";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ snicket2100 ];
> +    platforms = platforms.unix;

Thanks! Fixed.
