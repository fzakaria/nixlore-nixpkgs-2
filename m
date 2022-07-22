From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 22 Jul 2022 09:33:20 +0000
Message-ID: <169116.rc927475253@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.762b69f2ff4a@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.762b69f2ff4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r927475253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
> @@ -77,11 +77,12 @@ in
>    mkdir ./root
>    make-initrd-ng "$contentsPath" ./root
>    mkdir "$out"
> +  mkdir -p ./root/var/empty

```suggestion
  mkdir -p ./root/var/empty
  make-initrd-ng "$contentsPath" ./root
  mkdir "$out"
```
