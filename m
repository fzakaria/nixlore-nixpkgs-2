From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydrive2: init at 1.10.0
Date: Tue, 08 Sep 2020 18:45:09 +0000
Message-ID: <97415.rc485124568@nixpkgs.nixlore.dev>
In-Reply-To: <97415.r484403539@nixpkgs.nixlore.dev>
References: <97415@nixpkgs.nixlore.dev> <97415.r484403539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97415#discussion_r485124568
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9574,4 +9574,10 @@
> [...]
>    };
> +  stephenwithph = {
> +    name = "StephenWithPH";
> +    email = "StephenWithPH@users.noreply.github.com";
> +    github = "StephenWithPH";
> +    githubId = 2990492;
> +  };
>  }

Please make this into a separate commit:
```
maintainers: add <name>
```
also, please attempt to sort your entry
