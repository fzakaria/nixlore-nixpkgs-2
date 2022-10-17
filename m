From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.class_group_vdf: init at 0.0.4
Date: Mon, 17 Oct 2022 09:32:36 +0000
Message-ID: <196366.rc996830488@nixpkgs.nixlore.dev>
In-Reply-To: <196366.patch.1b00242e68fd@nixpkgs.nixlore.dev>
References: <196366@nixpkgs.nixlore.dev> <196366.patch.1b00242e68fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196366#discussion_r996830488
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/class_group_vdf/default.nix b/pkgs/development/ocaml-modules/class_group_vdf/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "class_group_vdf";
> +  version = "0.0.4";
> +  duneVersion = "3";
> +
> +  src = fetchFromGitLab {
> +    owner = "rrtoledo";

```suggestion
    owner = "nomadic-labs/cryptography";
```
