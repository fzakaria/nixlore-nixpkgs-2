From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-gravatar: init at 0.5.0
Date: Sun, 16 Jan 2022 23:14:32 +0000
Message-ID: <155214.rc785539973@nixpkgs.nixlore.dev>
In-Reply-To: <155214.r853782239@nixpkgs.nixlore.dev>
References: <155214@nixpkgs.nixlore.dev> <155214.r853782239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155214#discussion_r785539973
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
