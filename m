From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-anywhere: init at 1.0.0
Date: Fri, 15 Sep 2023 12:57:04 +0000
Message-ID: <255182.rc1327252061@nixpkgs.nixlore.dev>
In-Reply-To: <255182.patch.ab6829d12e49@nixpkgs.nixlore.dev>
References: <255182@nixpkgs.nixlore.dev> <255182.patch.ab6829d12e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255182#discussion_r1327252061
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-anywhere/package.nix b/pkgs/by-name/ni/nixos-anywhere/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Install nixos everywhere via ssh";
> +    homepage = "https://github.com/numtide/nixos-anywhere";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = teams.numtide.members;

What do you think of adding you, lassulus and phaer as maintainers instead?
