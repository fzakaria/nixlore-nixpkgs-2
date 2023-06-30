From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Fri, 30 Jun 2023 11:01:16 +0000
Message-ID: <238177.rc1247739217@nixpkgs.nixlore.dev>
In-Reply-To: <238177.rc1245808384@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev> <238177.rc1245808384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#discussion_r1247739217
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -4,7 +4,19 @@
>  , flutter
>  , supportsLinuxDesktop ? stdenv.hostPlatform.isLinux
>  , supportsAndroid ? stdenv.hostPlatform.isx86_64
> -, includedEngineArtifacts ? null
> +, includedEngineArtifacts ? {

i'm not sure to where
where do you think I should move the default value to?
