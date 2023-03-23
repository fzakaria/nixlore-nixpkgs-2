From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.magic-trace: init at 1.1.0
Date: Thu, 23 Mar 2023 19:58:00 +0000
Message-ID: <222652.rc1146759357@nixpkgs.nixlore.dev>
In-Reply-To: <222652.patch.d1833117a89a@nixpkgs.nixlore.dev>
References: <222652@nixpkgs.nixlore.dev> <222652.patch.d1833117a89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222652#discussion_r1146759357
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/spacetime_lib/default.nix b/pkgs/development/ocaml-modules/spacetime_lib/default.nix
> @@ -6,7 +6,6 @@ lib.throwIfNot (lib.versionAtLeast "4.12" ocaml.version)
>  buildDunePackage rec {
>    pname = "spacetime_lib";
>    version = "0.3.0";
> -
>    useDune2 = true;

```suggestion
  duneVersion = "2";
```
