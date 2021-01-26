From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: Fix or comment where fetchFromGitHub fetches a commit which is not on a branch on the specified repo
Date: Tue, 26 Jan 2021 15:38:29 +0000
Message-ID: <110857.rc564608893@nixpkgs.nixlore.dev>
In-Reply-To: <110857.patch.0e80a5f6cb1a@nixpkgs.nixlore.dev>
References: <110857@nixpkgs.nixlore.dev> <110857.patch.0e80a5f6cb1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110857#discussion_r564608893
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/acpi-call/default.nix b/pkgs/os-specific/linux/acpi-call/default.nix
> @@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "nix-community";
>      repo = "acpi_call";
> -    rev = "3d7c9fe5ed3fc5ed5bafd39d54b1fdc7a09ce710";
> -    sha256 = "09kp8zl392h99wjwzqrdw2xcfnsc944hzmfwi8n1y7m2slpdybv3";
> +    rev = "fe4cd0124099b88b61f83006023bc0d95e742e75";

Release 1.2.1 is not that much newer than this tag and includes fe4cd01. Maybe use it :thinking: ?
