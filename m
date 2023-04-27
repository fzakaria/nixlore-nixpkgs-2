From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass-embedded: init at 1.62.1
Date: Thu, 27 Apr 2023 16:13:49 +0000
Message-ID: <227286.rc1179409843@nixpkgs.nixlore.dev>
In-Reply-To: <227286.rc1179292788@nixpkgs.nixlore.dev>
References: <227286@nixpkgs.nixlore.dev> <227286.rc1179292788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227286#discussion_r1179409843
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dart-sass-embedded/default.nix b/pkgs/misc/dart-sass-embedded/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "dart-sass-embedded";
> +  version = "1.62.1";
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ ] ++ lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;

done :)
