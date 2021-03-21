From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bearssl: init at 0.6 & s6-networking bearssl backend
Date: Sun, 21 Mar 2021 19:47:11 +0000
Message-ID: <117136.rc598328123@nixpkgs.nixlore.dev>
In-Reply-To: <117136.patch.bee7f7cf7627@nixpkgs.nixlore.dev>
References: <117136@nixpkgs.nixlore.dev> <117136.patch.bee7f7cf7627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117136#discussion_r598328123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bearssl/default.nix b/pkgs/development/libraries/bearssl/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      * Be feature-rich and extensible. SSL/TLS has many defined cipher
> +        suites and extensions; BearSSL should implement most of them, and
> +        allow extra algorithm implementations to be added afterwards,
> +        possibly from third parties.
> +    '';
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = [ lib.maintainers.Profpatsch ];

```suggestion
    license = licenses.mit;
    platforms = platforms.all;
    maintainers = [ maintainers.Profpatsch ];
```
