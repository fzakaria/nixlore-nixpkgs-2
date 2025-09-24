From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ue5: init at 5.0.1
Date: Wed, 24 Sep 2025 08:49:46 +0000
Message-ID: <170443.rc2375044239@nixpkgs.nixlore.dev>
In-Reply-To: <170443.rc2373544246@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev> <170443.rc2373544246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443#discussion_r2375044239
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ue5/unwrapped.nix b/pkgs/games/ue5/unwrapped.nix
> @@ -0,0 +1,95 @@
> [...]
> +  pname = "ue5-unwrapped";
> +  version = "5.0.1";
> +
> +  sourceRoot = "UnrealEngine-${version}-release";
> +
> +  src = requireFile {
> +    name = "${sourceRoot}.zip";
> +    url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}-release";

can you give me the command? nix-store --add-path or something?
