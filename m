From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-git: init at 0.6.4
Date: Sun, 18 Apr 2021 06:55:34 +0000
Message-ID: <119642.rc615352614@nixpkgs.nixlore.dev>
In-Reply-To: <119642.rc615333705@nixpkgs.nixlore.dev>
References: <119642@nixpkgs.nixlore.dev> <119642.rc615333705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119642#discussion_r615352614
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/oh-my-git/default.nix b/pkgs/games/oh-my-git/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://ohmygit.org/";
> +    description = "An interactive Git learning game";
> +    license = with licenses; [ blueOak100 ];
> +    platforms   = [ "x86_64-linux" ];

I can try to get it to run under darwin. For that i need to adjust `godot*` (setting the build `platform`, conditionally adding the linux/darwin specific dependencies (e.g `alsaLib`) and so on.
