From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystore-explorer: init at 5.4.4
Date: Sun, 20 Dec 2020 02:11:37 +0000
Message-ID: <96046.rc546309036@nixpkgs.nixlore.dev>
In-Reply-To: <96046.rc545718649@nixpkgs.nixlore.dev>
References: <96046@nixpkgs.nixlore.dev> <96046.rc545718649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96046#discussion_r546309036
X-GitHub-Login: numinit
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

Changed to gpl3Only since keystore-explorer currently advertises GPL3 on github.
