From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.class_group_vdf: init at 0.0.4
Date: Tue, 18 Oct 2022 05:50:08 +0000
Message-ID: <196366.rc997743865@nixpkgs.nixlore.dev>
In-Reply-To: <196366.patch.1b00242e68fd@nixpkgs.nixlore.dev>
References: <196366@nixpkgs.nixlore.dev> <196366.patch.1b00242e68fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196366#discussion_r997743865
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/class_group_vdf/default.nix b/pkgs/development/ocaml-modules/class_group_vdf/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, fetchFromGitLab, buildDunePackage, ocaml

```suggestion
{ lib, fetchFromGitLab, buildDunePackage
```
