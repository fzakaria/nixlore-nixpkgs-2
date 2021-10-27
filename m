From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cleeyv as nixpkgs maintainer
Date: Wed, 27 Oct 2021 06:10:00 +0000
Message-ID: <142912.rc737135082@nixpkgs.nixlore.dev>
In-Reply-To: <142912.rc736928018@nixpkgs.nixlore.dev>
References: <142912@nixpkgs.nixlore.dev> <142912.rc736928018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142912#discussion_r737135082
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2143,6 +2143,12 @@
>      githubId = 199180;
>      name = "Claes Wallin";
>    };
> +  cleeyv = {

@SuperSandro2000 I should have provided a little more context perhaps. cleeyv had a PR that was merged updating a package. His name was missing from the maintainers list and that was breaking evaluation on master.
(it happens that I was just trying to do a nixpkgs-review at that time).
Thanks for keeping an eye out.
