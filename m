From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colloid-kde: init at unstable-2022-07-13
Date: Fri, 22 Jul 2022 14:24:01 +0000
Message-ID: <182131.rc927704825@nixpkgs.nixlore.dev>
In-Reply-To: <182131.rc927678633@nixpkgs.nixlore.dev>
References: <182131@nixpkgs.nixlore.dev> <182131.rc927678633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182131#discussion_r927704825
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colloid-kde/default.nix b/pkgs/data/themes/colloid-kde/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    name= HOME="$TMPDIR" \
> +    ./install.sh --dest $out/share/themes
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater {inherit pname version; };

Done.
