From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Sat, 23 Apr 2022 21:06:46 +0000
Message-ID: <169183.rc857035591@nixpkgs.nixlore.dev>
In-Reply-To: <169183.rc855284079@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev> <169183.rc855284079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#discussion_r857035591
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wp4nix/default.nix b/pkgs/development/tools/wp4nix/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Like wp2nix, but in go and using svn";
> +    homepage = "https://git.helsinki.tools/helsinki-systems/wp4nix";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ onny ];
> +    platforms = platforms.linux ++ platforms.darwin;

Please note that if this happens to run on darwin that's completely by accident and upstream 100% does not support any platform that is not linux
