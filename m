From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlaplus: 1.7.0 -> 1.7.1 base upon released jar file
Date: Wed, 24 Nov 2021 23:30:16 +0000
Message-ID: <146648.rc756479716@nixpkgs.nixlore.dev>
In-Reply-To: <146648.rc753700729@nixpkgs.nixlore.dev>
References: <146648@nixpkgs.nixlore.dev> <146648.rc753700729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146648#discussion_r756479716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3908,6 +3908,12 @@
>      githubId = 183879;
>      name = "Florian Klink";
>    };
> +  florentc = {

That was the wrong template... You can do that in this PR.

That is the right one:

----

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
