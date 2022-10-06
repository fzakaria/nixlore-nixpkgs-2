From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: init at v0.2.7
Date: Thu, 06 Oct 2022 07:49:34 +0000
Message-ID: <194518.rc988665942@nixpkgs.nixlore.dev>
In-Reply-To: <194518.patch.2e4667552573@nixpkgs.nixlore.dev>
References: <194518@nixpkgs.nixlore.dev> <194518.patch.2e4667552573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194518#discussion_r988665942
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librist/default.nix b/pkgs/development/libraries/librist/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cmocka
> +    mbedtls
> +  ];
> +
> +  meta = with lib; {
> +    description = "A library that can be used to easily add the RIST protocol to your application.";
> +    homepage = "https://code.videolan.org/rist/librist";
> +    license = licenses.bsd3;

```suggestion
    license = with licenses; [ bsd2 mit isc ];
```
This mirrors what [Debian uses](https://metadata.ftp-master.debian.org/changelogs//main/libr/librist/librist_0.2.7+dfsg-1_copyright) and looks reasonable
