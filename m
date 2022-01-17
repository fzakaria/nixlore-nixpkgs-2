From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mysides: new package for darwin
Date: Mon, 17 Jan 2022 18:36:50 +0000
Message-ID: <155053.rc786232854@nixpkgs.nixlore.dev>
In-Reply-To: <155053.patch.243eab4832a8@nixpkgs.nixlore.dev>
References: <155053@nixpkgs.nixlore.dev> <155053.patch.243eab4832a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155053#discussion_r786232854
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mysides/default.nix b/pkgs/os-specific/darwin/mysides/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -pv $out/bin
> +    cp "usr/local/bin/mysides" "$out/bin/mysides"
> +  '';
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
