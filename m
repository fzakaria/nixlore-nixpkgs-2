From: "babeuh" <babeuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiviewer-for-f1: init at 1.24.1
Date: Thu, 13 Jul 2023 22:07:18 +0000
Message-ID: <243291.rc1263094904@nixpkgs.nixlore.dev>
In-Reply-To: <243291.rc1263058914@nixpkgs.nixlore.dev>
References: <243291@nixpkgs.nixlore.dev> <243291.rc1263058914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243291#discussion_r1263094904
X-GitHub-Login: babeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "multiviewer-for-f1";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";

Fixed
