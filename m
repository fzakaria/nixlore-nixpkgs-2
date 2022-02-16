From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: init at 1.2.13
Date: Wed, 16 Feb 2022 02:11:39 +0000
Message-ID: <160251.rc807474424@nixpkgs.nixlore.dev>
In-Reply-To: <160251.patch.c2fc98a4aa14@nixpkgs.nixlore.dev>
References: <160251@nixpkgs.nixlore.dev> <160251.patch.c2fc98a4aa14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160251#discussion_r807474424
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "distrobox";
> +  version = "1.2.13";
> +
> +  src = fetchurl {
> +    url = "https://github.com/89luca89/distrobox/archive/refs/tags/1.2.13.tar.gz";
> +    sha256 = "00x6rrw1z2z2w1aw2l2v773n25rd25d8fmvz45i188gjp316kyq1";
> +  };

Maybe we can use `fetchFromGitHub`?
