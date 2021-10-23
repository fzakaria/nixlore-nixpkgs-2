From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Sat, 23 Oct 2021 14:25:13 +0000
Message-ID: <142282.rc734975964@nixpkgs.nixlore.dev>
In-Reply-To: <142282.rc734974359@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.rc734974359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r734975964
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/systemd.chapter.md b/doc/using/systemd.chapter.md
> @@ -0,0 +1,67 @@
> [...]
> +    Talk about `environment` how to use it and not passing secrets
> +    [ref](https://man.archlinux.org/man/systemd.exec.5.en#ENVIRONMENT)
> +  - Managing state
> +    Talk about StateDir RunDir WorkingDir and when to use each
> +  - Initialisation of state and dependents (e.g. database)
> +    Talk about adding a systemd service to handle database initialisation
> +  - Database management
> +    Talk about connection via a unix socket for more performance and reduced secret management

> What do you mean by actual resource

Anything where I can read up how to use the mentioned features :) 

Also, while I appreciated the overall idea, a general suggestion: we shouldn't duplicate too much systemd docs here because we'll risk having outdated information here in that case, but for now this document seems quite OK (just thought I'd mention this) :)
