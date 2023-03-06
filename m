From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidsoap 2.1.3 -> 2.1.4, and update dependencies
Date: Mon, 06 Mar 2023 09:26:01 +0000
Message-ID: <219552.rc1126141020@nixpkgs.nixlore.dev>
In-Reply-To: <219552.patch.42d7c833d416@nixpkgs.nixlore.dev>
References: <219552@nixpkgs.nixlore.dev> <219552.patch.42d7c833d416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219552#discussion_r1126141020
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/srt/default.nix b/pkgs/development/ocaml-modules/srt/default.nix
> @@ -6,13 +6,13 @@
>  
>  buildDunePackage rec {
>    pname = "srt";
> -  version = "0.2.1";
> +  version = "0.3.0";

```suggestion

  minimalOCamlVersion = "4.08";
  duneVersion = "3";
```
