From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mario: init at version 0.0.155
Date: Tue, 07 Jul 2020 16:44:57 +0000
Message-ID: <90695.rc451002680@nixpkgs.nixlore.dev>
In-Reply-To: <90695.patch.ca50bf606913@nixpkgs.nixlore.dev>
References: <90695@nixpkgs.nixlore.dev> <90695.patch.ca50bf606913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90695#discussion_r451002680
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6330,6 +6330,12 @@
> [...]
>      name = "peelz";
>    };
> +  python-mario = {
> +    email = "python-mario+nixpkgs@cordaz.com";
> +    github = "python-mario-bot";
> +    githubId = 50342915;
> +    name = "Python Mario Team";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
