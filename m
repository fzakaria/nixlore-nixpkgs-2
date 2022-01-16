From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security-too: init at 4.1.2
Date: Sun, 16 Jan 2022 23:16:32 +0000
Message-ID: <155212.rc785540962@nixpkgs.nixlore.dev>
In-Reply-To: <155212.r853782557@nixpkgs.nixlore.dev>
References: <155212@nixpkgs.nixlore.dev> <155212.r853782557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155212#discussion_r785540962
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
