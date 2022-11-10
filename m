From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-discord: init at unstable-2022-11-04
Date: Thu, 10 Nov 2022 04:17:37 +0000
Message-ID: <200462.rc1018636804@nixpkgs.nixlore.dev>
In-Reply-To: <200462.patch.05e4013ecdea@nixpkgs.nixlore.dev>
References: <200462@nixpkgs.nixlore.dev> <200462.patch.05e4013ecdea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200462#discussion_r1018636804
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11787,6 +11787,13 @@
> [...]
>    };
> +  robin = {
> +    name = "Robin";
> +    email = "robin@robin.town";
> +    matrix = "@robin:robin.town";
> +    github = "robintown";
> +    githubId = 48614497;
> +  };

Please add this in a separate commit (`maintainers: add robin`).
