From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-task: init at 2.8.1
Date: Wed, 22 Jul 2020 07:43:00 +0000
Message-ID: <93619.rc458597869@nixpkgs.nixlore.dev>
In-Reply-To: <93619.patch.60bca58f6f0d@nixpkgs.nixlore.dev>
References: <93619@nixpkgs.nixlore.dev> <93619.patch.60bca58f6f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93619#discussion_r458597869
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6160,6 +6160,12 @@
> [...]
>      name = "Sebastian Galkin";
>    };
> +  parasrah = {
> +    email = "nixos@parasrah.com";
> +    github = "parasrah";
> +    githubId = 14935550;
> +    name = "Brad Pfannmuller";
> +  };

You should add yourself to the maintainers in a separate commit with the message

```
maintainers: add parasrah
```
