From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at v20201021.1
Date: Mon, 09 Nov 2020 11:06:30 +0000
Message-ID: <101893.rc519726060@nixpkgs.nixlore.dev>
In-Reply-To: <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
References: <101893@nixpkgs.nixlore.dev> <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101893#discussion_r519726060
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eyewitness/default.nix b/pkgs/tools/security/eyewitness/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p $out/
> +    mv Python bin
> +    cp -r bin $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  doCheck = false;

Are tests failing (for what reason?) or are there no tests?
