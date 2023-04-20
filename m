From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.27.1 -> 0.28.1
Date: Thu, 20 Apr 2023 02:05:30 +0000
Message-ID: <226297.rc1172008217@nixpkgs.nixlore.dev>
In-Reply-To: <226297.rc1171935982@nixpkgs.nixlore.dev>
References: <226297@nixpkgs.nixlore.dev> <226297.rc1171935982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226297#discussion_r1172008217
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -99,16 +100,16 @@ buildPythonApplication rec {
>    CGO_ENABLED = 0;
>    GOFLAGS = "-trimpath";
>  
> -  configurePhase = let
> -    goModules = (buildGoModule {
> +  go-modules =(buildGoModule {

Fixed. I look forward to a formatting standard...
