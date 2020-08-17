From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.svglib: init at 1.0.0
Date: Mon, 17 Aug 2020 00:40:03 +0000
Message-ID: <95632.rc471181922@nixpkgs.nixlore.dev>
In-Reply-To: <95632.patch.629f362c2d5b@nixpkgs.nixlore.dev>
References: <95632@nixpkgs.nixlore.dev> <95632.patch.629f362c2d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95632#discussion_r471181922
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8416,6 +8416,12 @@
> [...]
>      name = "Matthieu Chevrier";
>    };
> +  trepetti = {
> +    email = "trepetti@cs.columbia.edu";
> +    github = "trepetti";
> +    githubId = 25440339;
> +    name = "Tom Repetti";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
