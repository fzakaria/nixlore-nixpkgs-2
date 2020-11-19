From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Thu, 19 Nov 2020 06:49:10 +0000
Message-ID: <104160.rc526629744@nixpkgs.nixlore.dev>
In-Reply-To: <104160.patch.b3f018e517f7@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev> <104160.patch.b3f018e517f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#discussion_r526629744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7289,6 +7289,12 @@
> [...]
>      name = "rembo10";
>    };
> +  remunds = {
> +    email = "raban.emunds@gmail.com";
> +    github = "remunds";
> +    githubId = 61607050;
> +    name = "R. Emunds";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
