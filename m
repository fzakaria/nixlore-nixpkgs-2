From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulture: init at 1.6
Date: Sun, 02 Aug 2020 01:41:12 +0000
Message-ID: <94396.rc464018905@nixpkgs.nixlore.dev>
In-Reply-To: <94396.patch.d988033cdae7@nixpkgs.nixlore.dev>
References: <94396@nixpkgs.nixlore.dev> <94396.patch.d988033cdae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94396#discussion_r464018905
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5181,6 +5181,12 @@
> [...]
>      name = "Nguyễn Gia Phong";
>    };
> +  mcwitt = {
> +    email = "mcwitt@gmail.com";
> +    github = "mcwitt";
> +    githubId = 319411;
> +    name = "Matt Wittmann";
> +  };

Please make this into a separate commit:

```
maintainers: add mcwitt
```
