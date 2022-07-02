From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offpunk: init at 1.4
Date: Sat, 02 Jul 2022 18:28:28 +0000
Message-ID: <179888.rc912388638@nixpkgs.nixlore.dev>
In-Reply-To: <179888.rc912364189@nixpkgs.nixlore.dev>
References: <179888@nixpkgs.nixlore.dev> <179888.rc912364189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179888#discussion_r912388638
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "04dzkzsan1cnrslsvfgn1whpwald8xy34wqzvq81hd2mvw9a2n69";
> +  };
> +
> +  buildInputs = [ makeWrapper ] ++ otherDependencies ++ pythonDependencies;
> +
> +  installPhase = ''
> +    install -D ./offpunk.py $out/bin/offpunk

If you meant `runHook preInstall` and `runHook postInstall`, it is now done. If you meant something else, please tell me.
