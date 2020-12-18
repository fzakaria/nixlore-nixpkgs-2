From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystore-explorer: init at 5.4.4
Date: Fri, 18 Dec 2020 09:47:14 +0000
Message-ID: <96046.rc545718649@nixpkgs.nixlore.dev>
In-Reply-To: <96046.patch.ce5d0b66b3d0@nixpkgs.nixlore.dev>
References: <96046@nixpkgs.nixlore.dev> <96046.patch.ce5d0b66b3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96046#discussion_r545718649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keystore-explorer/default.nix b/pkgs/applications/misc/keystore-explorer/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rm $out/kse.exe
> +    mv $out/kse.sh $out/keystore-explorer.sh
> +    ln -s $out/keystore-explorer.sh $out/bin/keystore-explorer
> +  '';
> +
> +  meta = {
> +    description = "Open source GUI replacement for the Java command-line utilities keytool and jarsigner";
> +    license = stdenv.lib.licenses.gpl3;

gpl3 is ambitious. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 .
