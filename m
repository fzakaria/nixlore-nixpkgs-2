From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Sat, 05 Mar 2022 03:09:36 +0000
Message-ID: <160246.rc820026769@nixpkgs.nixlore.dev>
In-Reply-To: <160246.rc816204019@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.rc816204019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r820026769
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postInstall = ''
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/droidmote
> +  '';
> +
> +  meta = with lib; {
> +    description = "Control your computer from your couch";
> +    homepage = "https://www.videomap.it/";
> +    license = licenses.unfree;

Their website is pretty shady so I couldnt find any other way to contact the devs directly apart from an equally shady telegram group. I gonna have to sit and wait for an answer but I think it is safe to set it as unfree and maybe change it later if necessary.
