From: "wesnel" <wesnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.roundrobin: init at 0.0.4
Date: Thu, 04 Aug 2022 17:44:18 +0000
Message-ID: <185087.rc938081879@nixpkgs.nixlore.dev>
In-Reply-To: <185087.rc937336216@nixpkgs.nixlore.dev>
References: <185087@nixpkgs.nixlore.dev> <185087.rc937336216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185087#discussion_r938081879
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/roundrobin/default.nix b/pkgs/development/python-modules/roundrobin/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "linnik";
> +    repo = pname;
> +    rev = "5a5b34f2cd3ab8aa6d4135b31ab512b2d9338c19";
> +    sha256 = "sha256-h+GcsHM0D4uBMcOng6mioC5o5AWbegiGqGYtuPoduM4=";
> +  };
> +

sure, good idea. i've added that now.
