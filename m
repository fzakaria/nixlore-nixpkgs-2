From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Mon, 25 Jan 2021 11:41:41 +0000
Message-ID: <110405.rc563659756@nixpkgs.nixlore.dev>
In-Reply-To: <110405.patch.1b6050092997@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.patch.1b6050092997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r563659756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -1,47 +1,100 @@
> [...]
> +      url =
> +        "https://git.alpinelinux.org/aports/plain/main/elfutils/musl-asm-ptrace-h.patch?id=2e3d4976eeffb4704cf83e2cc3306293b7c7b2e9";
> +      sha256 = "8D1wPcdgAkE/TNBOgsHaeTZYhd9l+9TrZg8d5C7kG6k=";
> +    })
> +    (fetchpatch {
> +      name = "musl-fts-obstack.patch";
> +      url =
> +        "https://git.alpinelinux.org/aports/plain/main/elfutils/musl-fts-obstack.patch?id=2e3d4976eeffb4704cf83e2cc3306293b7c7b2e9";

```suggestion
      url = "https://git.alpinelinux.org/aports/plain/main/elfutils/musl-fts-obstack.patch?id=2e3d4976eeffb4704cf83e2cc3306293b7c7b2e9";
```
