From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-wmbus: init at unstable-2022-05-07
Date: Sat, 18 Mar 2023 13:37:40 +0000
Message-ID: <221814.rc1141020783@nixpkgs.nixlore.dev>
In-Reply-To: <221814.patch.250c4c441462@nixpkgs.nixlore.dev>
References: <221814@nixpkgs.nixlore.dev> <221814.patch.250c4c441462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221814#discussion_r1141020783
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/rtl-wmbus/default.nix b/pkgs/applications/radio/rtl-wmbus/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Software defined receiver for Wireless M-Bus with RTL-SDR";
> +    homepage = "https://github.com/xaelsouth/rtl-wmbus";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ snicket2100 ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```
