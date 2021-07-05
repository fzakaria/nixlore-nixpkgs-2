From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icecat-bin: init at 60.7.0
Date: Mon, 05 Jul 2021 22:23:17 +0000
Message-ID: <128961.rc664143190@nixpkgs.nixlore.dev>
In-Reply-To: <128961.patch.d569ee3a08f7@nixpkgs.nixlore.dev>
References: <128961@nixpkgs.nixlore.dev> <128961.patch.d569ee3a08f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128961#discussion_r664143190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/icecat-bin/default.nix b/pkgs/applications/networking/browsers/icecat-bin/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "icecat-bin";
> +  version = "60.7.0";
> +
> +  src = fetchurl {
> +    url = "${mirror}/${version}/${name}-${version}.en-US.gnulinux-x86_64.tar.bz2";

```suggestion
    url = "https://mirror.tochlab.net/pub/gnu/gnuzilla/${version}/icecat-${version}.en-US.gnulinux-x86_64.tar.bz2";
```
