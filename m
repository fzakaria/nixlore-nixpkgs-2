From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Mon, 13 Feb 2023 00:47:02 +0000
Message-ID: <215860.rc1103908966@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103897300@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103897300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103908966
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
> @@ -91,17 +91,17 @@ stdenv.mkDerivation rec {
> [...]
>      makeWrapper $out/bin/dosbox-staging $out/bin/dosbox
>  
>      # Create a symlink to dosbox manual instead of merely copying it
>      pushd $out/share/man/man1/
> -    mv dosbox.1.gz ${pname}.1.gz
> -    ln -s ${pname}.1.gz dosbox.1.gz
> +    mv dosbox.1.gz ${self.pname}.1.gz
> +    ln -s ${self.pname}.1.gz dosbox.1.gz

Good idea!
