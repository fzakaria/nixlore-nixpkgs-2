From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retry: init at 1.04
Date: Tue, 18 May 2021 15:50:48 +0000
Message-ID: <123413.rc634516731@nixpkgs.nixlore.dev>
In-Reply-To: <123413.rc634081918@nixpkgs.nixlore.dev>
References: <123413@nixpkgs.nixlore.dev> <123413.rc634081918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123413#discussion_r634516731
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3651,6 +3651,12 @@
> [...]
>      name = "Tobias Happ";
>    };
> +  gfrascadorio = {
> +    email = "gfrascadorio@tutanota.com";
> +    github = "gfrascadorio";
> +    githubId = 37602871;
> +    name = "Galois";
> +  };

Separate commit or separate PR too?  I'm thinking you mean just a commit; if I split into a separate PR then wouldn't I need 2 more PRs: one to add my name and one to fix retry to reference the name.
