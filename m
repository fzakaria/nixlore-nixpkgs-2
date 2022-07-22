From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colloid-icon-theme: init at 2022-04-22
Date: Fri, 22 Jul 2022 14:17:28 +0000
Message-ID: <182127.rc927698673@nixpkgs.nixlore.dev>
In-Reply-To: <182127.rc927678290@nixpkgs.nixlore.dev>
References: <182127@nixpkgs.nixlore.dev> <182127.rc927678290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182127#discussion_r927698673
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/colloid-icon-theme/default.nix b/pkgs/data/icons/colloid-icon-theme/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      --dest $out/share/icons
> +
> +    jdupes --quiet --link-soft --recurse $out/share
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater {inherit pname version; };

Done.
