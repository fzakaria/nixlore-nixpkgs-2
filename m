From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 18:40:18 +0000
Message-ID: <115590.rc590624779@nixpkgs.nixlore.dev>
In-Reply-To: <115590.patch.d48e871ec0ef@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.patch.d48e871ec0ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590624779
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iscsi-root.nix b/nixos/tests/iscsi-root.nix
> @@ -0,0 +1,161 @@
> [...]
> +  { pkgs, lib, ... }:
> +    let
> +      initiatorName = "iqn.2020-08.org.linux-iscsi.initiatorhost:example";
> +      targetName = "iqn.2003-01.org.linux-iscsi.target.x8664:sn.acf8fd9c23af";
> +    in
> +      {
> +        name = "iscsi";
> +        skipLint = true;

todo: fixup, add maintainers
