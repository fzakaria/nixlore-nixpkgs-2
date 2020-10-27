From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snow: init at 20130616
Date: Tue, 27 Oct 2020 15:05:24 +0000
Message-ID: <101831.rc512771544@nixpkgs.nixlore.dev>
In-Reply-To: <101831.rc512532476@nixpkgs.nixlore.dev>
References: <101831@nixpkgs.nixlore.dev> <101831.rc512532476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101831#discussion_r512771544
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/snow/default.nix b/pkgs/tools/security/snow/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.darkside.com.au/snow/snow-${version}.tar.gz";
> +    sha256 = "0r9q45y55z4i0askkxmxrx0jr1620ypd870vz0hx2a6n9skimdy0";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv snow $out/bin

```sh
  install -Dm755 snow -t $out/bin
```
