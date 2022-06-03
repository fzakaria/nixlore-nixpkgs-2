From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Fri, 03 Jun 2022 12:15:49 +0000
Message-ID: <173613.rc888888621@nixpkgs.nixlore.dev>
In-Reply-To: <173613@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r888888621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/butler/default.nix b/pkgs/tools/games/butler/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Command-line itch.io helper";
> +    homepage = "https://github.com/itchio/butler";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

That needs to be set
