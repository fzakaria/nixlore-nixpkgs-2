From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borealis-cursors: init at 2.0
Date: Sun, 24 Sep 2023 10:33:13 +0000
Message-ID: <256799.rc1335159129@nixpkgs.nixlore.dev>
In-Reply-To: <256799.patch.0c657bb16860@nixpkgs.nixlore.dev>
References: <256799@nixpkgs.nixlore.dev> <256799.patch.0c657bb16860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256799#discussion_r1335159129
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borealis-cursors/package.nix b/pkgs/by-name/bo/borealis-cursors/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "borealis-cursors";
> +  version = "2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "alvatip";
> +    repo = "Borealis-cursors";
> +    rev = "d61a5e82ddb03341766d7e3d60065ad435300991";

Is there a reason why you cannot use the tag itself as the rev?
