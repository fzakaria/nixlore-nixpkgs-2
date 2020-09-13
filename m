From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 13 Sep 2020 16:49:24 +0000
Message-ID: <97768.rc487551446@nixpkgs.nixlore.dev>
In-Reply-To: <97768.patch.31a92dc31b5f@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev> <97768.patch.31a92dc31b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#discussion_r487551446
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-crc32c/default.nix b/pkgs/development/python-modules/google-crc32c/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    export CFLAGS="-I${pkgs.crc32c}/include"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/googleapis/python-crc32c";
> +    description = "Wrapper the google/crc32c hardware-based implementation of the CRC32C hashing algorithm";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ andir ];

I wouldn't add others as maintainers
```suggestion
    maintainers = with maintainers; [ freezeboy ];
```
