From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpagentparser: init at 1.9.1
Date: Sun, 16 Jan 2022 23:09:39 +0000
Message-ID: <155217.rc785537670@nixpkgs.nixlore.dev>
In-Reply-To: <155217.r853781766@nixpkgs.nixlore.dev>
References: <155217@nixpkgs.nixlore.dev> <155217.r853781766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155217#discussion_r785537670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4250,6 +4250,16 @@
> [...]
> +    github = "gador";
> +    githubId = 1883533;
> +    name = "Florian Brandes";
> +    keys = [{
> +      longkeyid = "rsa4096/0xBBB3E40E53797FD9";
> +      fingerprint = "0200 3EF8 8D2B CF2D 8F00  FFDC BBB3 E40E 5379 7FD9";
> +    }];
> +  };

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
