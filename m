From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.1
Date: Wed, 28 Jul 2021 04:55:26 +0000
Message-ID: <131741.rc677972182@nixpkgs.nixlore.dev>
In-Reply-To: <131741.patch.5d00a94575be@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev> <131741.patch.5d00a94575be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741#discussion_r677972182
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1124,6 +1124,12 @@
> [...]
>      name = "Balaji Sivaraman";
>    };
> +  balodja = {
> +    email = "balodja@gmail.com";
> +    github = "balodja";
> +    githubId = 294444;
> +    name = "Vladimir Korolev";
> +  };

Please make this into a separate commit:

```
maintainers: add balodja
```
