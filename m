From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 11:59:40 +0000
Message-ID: <104662.rc528652596@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528652596
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mi2ly/default.nix b/pkgs/applications/audio/mi2ly/default.nix
> @@ -2,9 +2,8 @@
> [...]
>    s = # Generated upstream information
>    rec {
> -    baseName="mi2ly";
> +    pname="mi2ly";
>      version="0.12";
> -    name="${baseName}-${version}";
>      hash="1b14zcwlvnxhjxr3ymyzg0mg4sbijkinzpxm641s859jxcgylmll";
>      url="https://download.savannah.gnu.org/releases/mi2ly/mi2ly.0.12.tar.bz2";

```suggestion
    url="https://download.savannah.gnu.org/releases/${pname}/${pname}.${version}.tar.bz2";
```
