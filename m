From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Tue, 16 Nov 2021 12:59:29 +0000
Message-ID: <140994.rc750248644@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.76bdd515c471@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.76bdd515c471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r750248644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ulogd/default.nix b/pkgs/os-specific/linux/ulogd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  libmnl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ulogd";
> +  version = "2.0.7";
> +
> +  src = fetchurl {
> +    url = "https://netfilter.org/projects/${pname}/files/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://netfilter.org/projects/ulogd/files/ulogd-${version}.tar.bz2";
```
