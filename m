From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcon: init at 0.5
Date: Mon, 31 Aug 2020 15:50:57 +0000
Message-ID: <89227.rc480223123@nixpkgs.nixlore.dev>
In-Reply-To: <89227@nixpkgs.nixlore.dev>
References: <89227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89227#discussion_r480223123
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2534,6 +2534,12 @@
> [...]
>      name = "f--t";
>    };
> +  f4814n = {
> +    email = "me@f4814n.de";
> +    github = "f4814";
> +    githubId = 11909469;
> +    name = "Fabian Geiselhart";
> +  };

commit should be:
```
maintainers: add f4814n
```
