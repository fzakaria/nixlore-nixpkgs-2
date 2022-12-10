From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 16.2.4
Date: Sat, 10 Dec 2022 16:36:55 +0000
Message-ID: <205456.rc1045106393@nixpkgs.nixlore.dev>
In-Reply-To: <205456.rc1045102340@nixpkgs.nixlore.dev>
References: <205456@nixpkgs.nixlore.dev> <205456.rc1045102340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205456#discussion_r1045106393
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -49,8 +49,8 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "vmware-workstation";
> -  version = "16.2.3";
> -  build = "19376536";
> +  version = "16.2.4";

Note this PR targets 22.11; major version bumps wouldn't be appropriate. Workstation 17 is available in `nixos-unstable`.

Edit: I have no strong opinion and am fine with abandoning in favor of a backport. Support for v16 ends this month, yet v17 might require a license upgrade.
