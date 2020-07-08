From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server: init at 1.2020.14
Date: Wed, 08 Jul 2020 00:49:31 +0000
Message-ID: <92582.rc451221124@nixpkgs.nixlore.dev>
In-Reply-To: <92582.patch.bf278a4cee27@nixpkgs.nixlore.dev>
References: <92582@nixpkgs.nixlore.dev> <92582.patch.bf278a4cee27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92582#discussion_r451221124
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8170,6 +8170,12 @@
>      githubId = 483735;
>      name = "Dmitry Geurkov";
>    };
> +  truh = {

IIRC, adding yourself as a maintainer is preferred to be a separate commit.
Something like, "maintainers: add truh". Then apply the plantuml-server commit.
