From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gensio: 2.1.7 -> 2.2.1, ser2net: 4.2.1 -> 4.3.0
Date: Sun, 10 Jan 2021 11:57:01 +0000
Message-ID: <108808.rc554556715@nixpkgs.nixlore.dev>
In-Reply-To: <108808.patch.78dd741ec77c@nixpkgs.nixlore.dev>
References: <108808@nixpkgs.nixlore.dev> <108808.patch.78dd741ec77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108808#discussion_r554556715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gensio/default.nix b/pkgs/development/libraries/gensio/default.nix
> @@ -1,21 +1,41 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "07m8rbdk05biarc9xskwcx9lghj0dff1msxasfc6hi3jywc3xaih";
> +    sha256 = "083khzvyvcgi9j99hbaswglivm9s6dly6spjvisvyacavaybgwgb";
> +  };
> +
> +  patches =  [
> +    (fetchpatch {

```suggestion
    # Fix compile error if openipmi isn't present
    (fetchpatch {
```
