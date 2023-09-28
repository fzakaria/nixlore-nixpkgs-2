From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shelldap: 1.4.0 -> 1.5.1
Date: Thu, 28 Sep 2023 06:41:33 +0000
Message-ID: <257777.rc1339606316@nixpkgs.nixlore.dev>
In-Reply-To: <257777.patch.46df5fb3f439@nixpkgs.nixlore.dev>
References: <257777@nixpkgs.nixlore.dev> <257777.patch.46df5fb3f439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257777#discussion_r1339606316
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shelldap/default.nix b/pkgs/tools/misc/shelldap/default.nix
> @@ -1,26 +1,50 @@
> [...]
> +
>    installPhase = ''
>      runHook preInstall
>      install -Dm555 -t $out/bin shelldap
>      runHook preInstall
>    '';
> +
> +  doCheck = false;

please add a comment on why checks are disabled
