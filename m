From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: specify lgpl3Only license
Date: Sat, 05 Jun 2021 19:17:50 +0000
Message-ID: <125829.rc646026094@nixpkgs.nixlore.dev>
In-Reply-To: <125829.patch.38db89df057d@nixpkgs.nixlore.dev>
References: <125829@nixpkgs.nixlore.dev> <125829.patch.38db89df057d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125829#discussion_r646026094
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Fast and robust (System)Verilog simulator/compiler";
>      homepage    = "https://www.veripool.org/wiki/verilator";
> -    license     = licenses.lgpl3;
> +    license     = licenses.lgpl3Only;

The code seems to be [dual-licensed](https://github.com/verilator/verilator#open-license).

```suggestion
    license     = with licenses; [ lgpl3Only artistic2 ];
```
