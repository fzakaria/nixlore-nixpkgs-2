From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:10:04 +0000
Message-ID: <104662.rc528658022@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528658022
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firejail/default.nix b/pkgs/os-specific/linux/firejail/default.nix
> @@ -2,22 +2,21 @@
> [...]
>    s = # Generated upstream information
>    rec {
> -    baseName="firejail";
> +    pname="firejail";
>      version="0.9.64";
> -    name="${baseName}-${version}";
> -    url="mirror://sourceforge/firejail/firejail/firejail-${version}.tar.xz";
> +    url="mirror://sourceforge/firejail/firejail/${pname}-${version}.tar.xz";

```suggestion
    url="mirror://sourceforge/${pname}/${pname}/${pname}-${version}.tar.xz";
```
