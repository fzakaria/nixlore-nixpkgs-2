From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen: init at unstable-2021-02-23
Date: Thu, 10 Aug 2023 11:42:20 +0000
Message-ID: <248326.rc1289996023@nixpkgs.nixlore.dev>
In-Reply-To: <248326.patch.8a31fb772ba1@nixpkgs.nixlore.dev>
References: <248326@nixpkgs.nixlore.dev> <248326.patch.8a31fb772ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248326#discussion_r1289996023
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frozen/default.nix b/pkgs/development/libraries/frozen/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cesanta/frozen";
> +    description = "minimal JSON parser for C, targeted for embedded systems";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ thillux ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/cesanta/frozen";
    description = "Minimal JSON parser for C, targeted for embedded systems";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ thillux ];
    platforms = lib.platforms.unix;
  };
```
