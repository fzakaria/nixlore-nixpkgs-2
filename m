From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_4_14: remove
Date: Sat, 14 Oct 2023 22:42:05 +0000
Message-ID: <260415.rc1359667164@nixpkgs.nixlore.dev>
In-Reply-To: <260415.patch.17d99c500b93@nixpkgs.nixlore.dev>
References: <260415@nixpkgs.nixlore.dev> <260415.patch.17d99c500b93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260415#discussion_r1359667164
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -599,6 +575,7 @@ in {
>      linux_6_5 = recurseIntoAttrs (packagesFor kernels.linux_6_5);
>    } // lib.optionalAttrs config.allowAliases {
>      linux_4_9 = throw "linux 4.9 was removed because it will reach its end of life within 22.11"; # Added 2022-11-08
> +    linux_4_14 = throw "linux 4.9 was removed because it will reach its end of life within 23.11"; # Added 2023-10-11

```suggestion
    linux_4_14 = throw "linux 4.14 was removed because it will reach its end of life within 23.11"; # Added 2023-10-11
```
