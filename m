From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Tue, 26 Jul 2022 19:16:16 +0000
Message-ID: <173681.rc930328969@nixpkgs.nixlore.dev>
In-Reply-To: <173681.rc923184935@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.rc923184935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r930328969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make
> +    runHook postBuild
> +  '';
> +

I currently don't have time to deeply debug this but if you tried to get it working and currently it does not I would suggest to just disable tests for now with a comment why the tests are not working.
