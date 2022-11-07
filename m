From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: mark 18 as EOL
Date: Mon, 07 Nov 2022 01:13:55 +0000
Message-ID: <199941.rc1014932524@nixpkgs.nixlore.dev>
In-Reply-To: <199941.patch.9af8b0184232@nixpkgs.nixlore.dev>
References: <199941@nixpkgs.nixlore.dev> <199941.patch.9af8b0184232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199941#discussion_r1014932524
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/meta.nix b/pkgs/development/compilers/openjdk/meta.nix
> @@ -5,7 +5,7 @@ lib: version: with lib; {
>    maintainers = with maintainers; [ edwtjo asbachb ];
>    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" "armv6l-linux" ];
>    mainProgram = "java";
> -  knownVulnerabilities = optionals (builtins.elem (versions.major version) [ "12" "13" "14" "15" "16" ]) [
> +  knownVulnerabilities = optionals (builtins.elem (versions.major version) [ "12" "13" "14" "15" "16" "18" ]) [

What about 17? (no, I am not a heavy java user.)
