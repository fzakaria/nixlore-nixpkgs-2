From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replacement: init at 0.4.4
Date: Wed, 12 Aug 2020 07:02:16 +0000
Message-ID: <95210.rc469047040@nixpkgs.nixlore.dev>
In-Reply-To: <95210.rc469046390@nixpkgs.nixlore.dev>
References: <95210@nixpkgs.nixlore.dev> <95210.rc469046390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95210#discussion_r469047040
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/replacement/default.nix b/pkgs/development/tools/misc/replacement/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.4.4";
> +
> +  disabled = !isPy3k;
> +
> +  src = builtins.fetchGit {
> +    url = "https://siriobalmelli@github.com/siriobalmelli/${pname}.git";
> +    rev = "1b85abf70b27bb6f05325a5667cdce5276c2cf69";  # tagged v0.4.4
> +  };

Don't forget to use `rev = "v${0.4.4}";` instead.
