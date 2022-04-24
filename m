From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Sun, 24 Apr 2022 22:32:36 +0000
Message-ID: <169183.rc857186888@nixpkgs.nixlore.dev>
In-Reply-To: <169183.rc855284079@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev> <169183.rc855284079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#discussion_r857186888
X-GitHub-Login: SuperSandro2000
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

We can also set this to linux only. Whatever suits you. Definitely should not be the default repeated.
