From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] superTuxKart: 1.2 -> 1.3
Date: Wed, 06 Oct 2021 22:14:56 +0000
Message-ID: <140804.rc723713806@nixpkgs.nixlore.dev>
In-Reply-To: <140804.patch.23dab135572c@nixpkgs.nixlore.dev>
References: <140804@nixpkgs.nixlore.dev> <140804.patch.23dab135572c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140804#discussion_r723713806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -65,24 +67,16 @@ in
> [...]
>      rev = version;
> -    sha256 = "1f98whk0v45jgwcsbdsb1qfambvrnbbgwq0w28kjz4278hinwzq6";
> +    sha256 = "1llyxkdc4m9gnjxqaxlpwvv3ayvpw2bfjzfkkrljaxhznq811g0l";
>      name = dir;
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
