From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howard-hinnant-date: unstable-2020-03-09 -> 3.0.1
Date: Sat, 28 Aug 2021 06:04:54 +0000
Message-ID: <135994.rc697815594@nixpkgs.nixlore.dev>
In-Reply-To: <135994.patch.1d7311d36fba@nixpkgs.nixlore.dev>
References: <135994@nixpkgs.nixlore.dev> <135994.patch.1d7311d36fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135994#discussion_r697815594
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/howard-hinnant-date/default.nix b/pkgs/development/libraries/howard-hinnant-date/default.nix
> @@ -1,20 +1,21 @@
> [...]
> -    rev = "4c1968b8f038483037cadfdbad3215ce21d934bb";
> -    sha256 = "0dywrf18v1znfnz0gdxgi2ydax466zq34gc1vvg2k7vq17a30wq3";
> +    rev = "v${version}";
> +    sha256 = "1qk7pgnk0bpinja28104qha6f7r1xwh5dy3gra7vjkqwl0jdwa35";
>    };
>  
>    patches = [
>      (fetchpatch {

```suggestion
    # Add pkg-config file
    # https://github.com/HowardHinnant/date/pull/538
    (fetchpatch {
```
