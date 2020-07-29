From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teip: init at 1.2.1
Date: Wed, 29 Jul 2020 08:17:09 +0000
Message-ID: <94094.rc462121797@nixpkgs.nixlore.dev>
In-Reply-To: <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
References: <94094@nixpkgs.nixlore.dev> <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94094#discussion_r462121797
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3132,6 +3132,12 @@
>      githubId = 7385287;
>      name = "Lana Black";
>    };
> +  greymd = {

IIRC, adding yourself as a maintainer is preferred to be a separate commit.

Something like, maintainers: add greymd. Then apply the teip commit.
