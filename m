From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dvc-task: init at 0.1.2
Date: Sat, 06 Aug 2022 02:59:54 +0000
Message-ID: <185317.rc939472156@nixpkgs.nixlore.dev>
In-Reply-To: <185317@nixpkgs.nixlore.dev>
References: <185317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185317#discussion_r939472156
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -923,6 +923,15 @@
> [...]
> +    email = "anthony@roussel.dev";
> +    github = "anthonyroussel";
> +    githubId = 220084;
> +    name = "Anthony Roussel";
> +    keys = [{
> +      fingerprint = "472D 368A F107 F443 F3A5  C712 9DC4 987B 1A55 E75E";
> +    }];
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
