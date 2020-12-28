From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a52dec: 0.7.4p4 -> 0.7.4
Date: Mon, 28 Dec 2020 23:56:51 +0000
Message-ID: <107847.rc549522037@nixpkgs.nixlore.dev>
In-Reply-To: <107847.patch.fdb136401fc5@nixpkgs.nixlore.dev>
References: <107847@nixpkgs.nixlore.dev> <107847.patch.fdb136401fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107847#discussion_r549522037
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
> @@ -18,10 +19,10 @@ stdenv.mkDerivation rec {
>    # but it's better to disable tests than loose ASLR on i686
>    doCheck = !stdenv.isi686;
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "ATSC A/52 stream decoder";
>      homepage = "http://liba52.sourceforge.net/";

```suggestion
    homepage = "https://liba52.sourceforge.net/";
```
