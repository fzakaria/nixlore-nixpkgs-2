From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynalist: init at 1.0.5
Date: Mon, 18 Jan 2021 11:23:57 +0000
Message-ID: <98612.rc559497183@nixpkgs.nixlore.dev>
In-Reply-To: <98612.patch.30db472bd431@nixpkgs.nixlore.dev>
References: <98612@nixpkgs.nixlore.dev> <98612.patch.30db472bd431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98612#discussion_r559497183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dynalist/default.nix b/pkgs/applications/misc/dynalist/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "dynalist";
> +  version = "1.0.5";
> +
> +  src = fetchurl {
> +      url = "https://dynalist.io/standalone/download?file=dynalist.tar.gz";

Please upload the archive to web.archive.org.
