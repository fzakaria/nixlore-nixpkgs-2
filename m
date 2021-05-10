From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: 1.2.0 -> 1.4.0
Date: Mon, 10 May 2021 22:32:05 +0000
Message-ID: <122405.rc629724635@nixpkgs.nixlore.dev>
In-Reply-To: <122405.patch.e306b54fe468@nixpkgs.nixlore.dev>
References: <122405@nixpkgs.nixlore.dev> <122405.patch.e306b54fe468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122405#discussion_r629724635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megacmd/default.nix b/pkgs/applications/misc/megacmd/default.nix
> @@ -80,9 +81,9 @@ stdenv.mkDerivation rec {
> [...]
> -    homepage    = "https://mega.nz/";
> -    license     = licenses.unfree;
> -    platforms   = [ "i686-linux" "x86_64-linux" ];
> -    maintainers = [ maintainers.wedens ];
> +    homepage = "https://mega.nz/";
> +    license = with licenses; [ bsd2 gpl3Only ];
> +    platforms = [ "i686-linux" "x86_64-linux" ];
> +    maintainers = with maintainers; [ lunik1 wedens ];

```suggestion
    maintainers = with maintainers; [ lunik1 ];
```
