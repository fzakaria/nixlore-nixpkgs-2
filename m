From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvbcsa: add package
Date: Tue, 19 Apr 2022 14:28:06 +0000
Message-ID: <168617.rc853144794@nixpkgs.nixlore.dev>
In-Reply-To: <168617.patch.d89adda6ea57@nixpkgs.nixlore.dev>
References: <168617@nixpkgs.nixlore.dev> <168617.patch.d89adda6ea57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168617#discussion_r853144794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdvbcsa/default.nix b/pkgs/development/libraries/libdvbcsa/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  doCheck = true;
> +
> +  meta = {
> +    description = "A free implementation of the DVB Common Scrambling Algorithm with encryption and decryption capabilities";
> +    homepage = "http://www.videolan.org/developers/libdvbcsa.html";
> +    platforms = lib.platforms.unix;
> +    license = lib.licenses.gpl1;
> +    maintainers = [ melias122 ];

```suggestion
    maintainers = with lib.maintainers; [ melias122 ];
```

The maintainer objects are below `lib.maintainers`.
