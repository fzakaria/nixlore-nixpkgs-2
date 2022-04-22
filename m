From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sjcl: init at 0.2.1
Date: Fri, 22 Apr 2022 18:46:15 +0000
Message-ID: <167951.rc856488146@nixpkgs.nixlore.dev>
In-Reply-To: <167951.patch.062625ed072a@nixpkgs.nixlore.dev>
References: <167951@nixpkgs.nixlore.dev> <167951.patch.062625ed072a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167951#discussion_r856488146
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1534,6 +1534,12 @@
> [...]
>      name = "Alexey Lebedeff";
>    };
> +  binsky = {
> +    email = "timo@binsky.org";
> +    github = "binsky08";
> +    githubId = 30630233;
> +    name = "Timo Triebensky";
> +  };

Move this into a separate commit `maintainers: add binsky`, since you're touch a different file/attribute.
