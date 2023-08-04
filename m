From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {cdrdao,whipper}: support Darwin and add patch
Date: Fri, 04 Aug 2023 09:03:27 +0000
Message-ID: <247063.rc1284175920@nixpkgs.nixlore.dev>
In-Reply-To: <247063.patch.8d08ce1f93bf@nixpkgs.nixlore.dev>
References: <247063@nixpkgs.nixlore.dev> <247063.patch.8d08ce1f93bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247063#discussion_r1284175920
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdrdao/default.nix b/pkgs/tools/cd-dvd/cdrdao/default.nix
> @@ -1,21 +1,60 @@
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ libvorbis libmad libao ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libiconv

```suggestion
```
