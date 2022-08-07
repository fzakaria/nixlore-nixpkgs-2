From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] promise_jsoo: init at 0.3.1
Date: Sun, 07 Aug 2022 20:34:43 +0000
Message-ID: <172194.rc939719205@nixpkgs.nixlore.dev>
In-Reply-To: <172194.patch.2a7df3905c4a@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev> <172194.patch.2a7df3905c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194#discussion_r939719205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildDunePackage rec {
> +  pname = "promise_jsoo";
> +  version = "0.3.1";
> +  minimumOCamlVersion = "4.02";
> +  useDune2 = lib.versionAtLeast ocaml.version "4.08";
> +
> +  src = fetchurl {
> +    url = "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";

```suggestion
    url = "https://github.com/mnxn/promise_jsoo/releases/download/v${version}/promise_jsoo-v${version}.tbz";
```
