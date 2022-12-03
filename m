From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Sat, 03 Dec 2022 01:13:12 +0000
Message-ID: <200756.rc1038656325@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1038656325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/hugegraph/unwrapped.nix b/pkgs/servers/nosql/hugegraph/unwrapped.nix
> @@ -0,0 +1,59 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mv ${pname}-${version} $out
> +    runHook postInstall
> +  '';

Missing meta
