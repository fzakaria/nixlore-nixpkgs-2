From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.7.9 -> 2.0.9
Date: Mon, 12 Dec 2022 06:55:47 +0000
Message-ID: <202175.rc1045459818@nixpkgs.nixlore.dev>
In-Reply-To: <202175.patch.578bd38b65db@nixpkgs.nixlore.dev>
References: <202175@nixpkgs.nixlore.dev> <202175.patch.578bd38b65db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202175#discussion_r1045459818
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -1,29 +1,43 @@
> [...]
>  let
> -  mkRambox = opts: callPackage (import ./rambox.nix opts) {};
> -in
> -mkRambox rec {
>    pname = "rambox";
> -  version = "0.7.9";
> +  version = "2.0.9";
> +  name = "${pname}-${version}";

```suggestion
```
