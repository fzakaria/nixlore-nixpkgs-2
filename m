From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a52dec: 0.7.4p4 -> 0.7.4
Date: Mon, 28 Dec 2020 23:56:09 +0000
Message-ID: <107847.rc549521851@nixpkgs.nixlore.dev>
In-Reply-To: <107847.patch.fdb136401fc5@nixpkgs.nixlore.dev>
References: <107847@nixpkgs.nixlore.dev> <107847.patch.fdb136401fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107847#discussion_r549521851
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
> @@ -1,11 +1,12 @@
> [...]
> -  name = "a52dec-0.7.4p4";
> +  pname = "a52dec";
> +  version = "0.7.4";
>  
>    src = fetchurl {
> -    url = "${meta.homepage}/files/a52dec-0.7.4.tar.gz";
> -    sha256 = "0czccp4fcpf2ykp16xcrzdfmnircz1ynhls334q374xknd5747d2";
> +    url = "${meta.homepage}/files/a52dec-${version}.tar.gz";

```suggestion
    url = "${meta.homepage}/files/${pname}-${version}.tar.gz";
```
