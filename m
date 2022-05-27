From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panoply: init at 5.0.6
Date: Fri, 27 May 2022 17:17:37 +0000
Message-ID: <174758.rc883801405@nixpkgs.nixlore.dev>
In-Reply-To: <174758.patch.0c7387d81766@nixpkgs.nixlore.dev>
References: <174758@nixpkgs.nixlore.dev> <174758.patch.0c7387d81766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174758#discussion_r883801405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/panoply/default.nix b/pkgs/tools/misc/panoply/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp panoply.sh $out/bin/panoply
> +    cp -r jars $out/bin

Does this really add a jars command? If it is a directory it should go somewhere else.
