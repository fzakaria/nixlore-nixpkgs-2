From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-qr: init at 0.1.0
Date: Sun, 11 Jul 2021 14:54:45 +0000
Message-ID: <129908.rc667493564@nixpkgs.nixlore.dev>
In-Reply-To: <129908.patch.85f3a06c9f13@nixpkgs.nixlore.dev>
References: <129908@nixpkgs.nixlore.dev> <129908.patch.85f3a06c9f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129908#discussion_r667493564
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/quill-qr/default.nix b/pkgs/tools/security/quill-qr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, qrencode
> +, stdenv
> +, util-linux
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "quill-qr";
> +  version = "e66726bda5177975bca11507214236d841eed32b";

When fetching an unreleased commit from a repositoy, the `unstable-<commit-date>` formatting should be used. See https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
