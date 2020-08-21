From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rargs: init at 0.3.0
Date: Fri, 21 Aug 2020 18:11:25 +0000
Message-ID: <95509.rc474851835@nixpkgs.nixlore.dev>
In-Reply-To: <95509.patch.65f008ae4861@nixpkgs.nixlore.dev>
References: <95509@nixpkgs.nixlore.dev> <95509.patch.65f008ae4861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95509#discussion_r474851835
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6320,6 +6320,12 @@
> [...]
>      name = "Piotr Bogdan";
>    };
> +  pblkt = {
> +    email = "pebblekite@gmail.com";
> +    github = "pblkt";
> +    githubId = 6498458;
> +    name = "pebble kite";
> +  };

sorry for churn again

Please make this into a separate commit:
```
maintainers: add <name>
```
