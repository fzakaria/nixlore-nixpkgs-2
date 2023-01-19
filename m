From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: 1.3.2 -> 2.0
Date: Thu, 19 Jan 2023 01:12:41 +0000
Message-ID: <211431.rc1080718261@nixpkgs.nixlore.dev>
In-Reply-To: <211431.patch.90a772967006@nixpkgs.nixlore.dev>
References: <211431@nixpkgs.nixlore.dev> <211431.patch.90a772967006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211431#discussion_r1080718261
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/tangram/default.nix b/pkgs/applications/networking/instant-messengers/tangram/default.nix
> @@ -27,15 +45,35 @@ stdenv.mkDerivation rec {
>      ninja
>      pkg-config
>      python3
> +    blueprint-compiler
>      wrapGAppsHook

Why keeping wrapGAppsHook here only to set dontWrapGApps later? (Or it has some side effects that I don't know)
