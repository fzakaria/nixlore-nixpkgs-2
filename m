From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goatcounter: init at 2.3.3
Date: Mon, 05 Sep 2022 07:23:03 +0000
Message-ID: <172930.rc962569141@nixpkgs.nixlore.dev>
In-Reply-To: <172930.patch.2d8951d64f89@nixpkgs.nixlore.dev>
References: <172930@nixpkgs.nixlore.dev> <172930.patch.2d8951d64f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172930#discussion_r962569141
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goatcounter/default.nix b/pkgs/tools/misc/goatcounter/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule rec {
> +  pname = "goatcounter";
> +  version = "2.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "arp242";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
