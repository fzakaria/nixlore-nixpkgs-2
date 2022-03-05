From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Sat, 05 Mar 2022 16:10:03 +0000
Message-ID: <160246.rc820120607@nixpkgs.nixlore.dev>
In-Reply-To: <160246.rc820117623@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.rc820117623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r820120607
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Control your computer from your couch";
> +    homepage = "https://www.videomap.it/";
> +    license = licenses.unfreeRedistributable;

Oh no, sorry, I did it by mistake, still waiting, lemme roll this back
