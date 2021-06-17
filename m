From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drogon: init at 1.6.0
Date: Thu, 17 Jun 2021 01:44:21 +0000
Message-ID: <127117.rc653165579@nixpkgs.nixlore.dev>
In-Reply-To: <127117.patch.9965d9ce43d6@nixpkgs.nixlore.dev>
References: <127117@nixpkgs.nixlore.dev> <127117.patch.9965d9ce43d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127117#discussion_r653165579
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10650,6 +10650,12 @@
> [...]
>      name = "Uri Baghin";
>    };
> +  urlordjames = {
> +    email = "urlordjames@gmail.com";
> +    github = "urlordjames";
> +    githubId = 32751441;
> +    name = "urlordjames";
> +  };

Please make this into a separate commit:

```
maintainers: add urlordjames
```
