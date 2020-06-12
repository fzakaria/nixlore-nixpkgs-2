From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.iterm2: init at 1.14
Date: Fri, 12 Jun 2020 17:00:50 +0000
Message-ID: <90199.rc439538377@nixpkgs.nixlore.dev>
In-Reply-To: <90199.patch.276725390325@nixpkgs.nixlore.dev>
References: <90199@nixpkgs.nixlore.dev> <90199.patch.276725390325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90199#discussion_r439538377
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3514,6 +3514,12 @@
> [...]
>      name = "Jens Binkert";
>    };
> +  jeremyschlatter = {
> +    email = "github@jeremyschlatter.com";
> +    github = "jeremyschlatter";
> +    githubId = 5741620;
> +    name = "Jeremy Schlatter";
> +  };

Please make this into a separate commit:

```
maintainers: add jeremyschlatter
```
