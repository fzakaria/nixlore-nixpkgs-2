From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarchism: fix src
Date: Tue, 17 Nov 2020 16:57:27 +0000
Message-ID: <104059.rc525323666@nixpkgs.nixlore.dev>
In-Reply-To: <104059.patch.673ef88de51a@nixpkgs.nixlore.dev>
References: <104059@nixpkgs.nixlore.dev> <104059.patch.673ef88de51a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104059#discussion_r525323666
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/anarchism/default.nix b/pkgs/data/documentation/anarchism/default.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
>      domain = "salsa.debian.org";
>      owner = "debian";
>      repo = pname;
> -    rev = "debian%2F${version}"; # %2F = urlquote("/")
> +    rev = "debian/${version}"; # %2F = urlquote("/")

```suggestion
    rev = "debian/${version}";
```
comment not needed anymore
