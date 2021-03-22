From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faraday-{lwt,lwt-unix,async}: add Faraday runtimes
Date: Mon, 22 Mar 2021 08:19:49 +0000
Message-ID: <117162.rc598502515@nixpkgs.nixlore.dev>
In-Reply-To: <117162.patch.eb370233e478@nixpkgs.nixlore.dev>
References: <117162@nixpkgs.nixlore.dev> <117162.patch.eb370233e478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117162#discussion_r598502515
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/faraday/async.nix b/pkgs/development/ocaml-modules/faraday/async.nix
> @@ -0,0 +1,12 @@
> +{ buildDunePackage, faraday, core, async }:
> +
> +buildDunePackage rec {
> +  pname = "faraday-async";
> +  inherit (faraday) version src useDune2 minimumOCamlVersion;

```suggestion
  inherit (faraday) version src useDune2;
  
  minimumOCamlVersion = "4.08";
```
