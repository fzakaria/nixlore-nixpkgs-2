From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Mon, 10 Jan 2022 14:27:57 +0000
Message-ID: <154261.rc781238463@nixpkgs.nixlore.dev>
In-Reply-To: <154261.patch.40717eab0f41@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev> <154261.patch.40717eab0f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#discussion_r781238463
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2012,6 +2012,13 @@
> [...]
>    };
> +  chayleaf = {
> +    email = "chayleaf-nix@pavluk.org";
> +    name = "Ivan Pavluk";
> +    matrix = "chayleaf:matrix.pavluk.org";
> +    github = "pavlukivan";
> +    githubId = 9590981;
> +  };

Should be in a different commit: `maintainers: add chayleaf`
