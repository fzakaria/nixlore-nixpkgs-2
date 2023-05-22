From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Mon, 22 May 2023 19:30:09 +0000
Message-ID: <232862.rc1200954725@nixpkgs.nixlore.dev>
In-Reply-To: <232862.patch.45ffb3351448@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev> <232862.patch.45ffb3351448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#discussion_r1200954725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gotosocial.md b/nixos/modules/services/web-apps/gotosocial.md
> @@ -0,0 +1,64 @@
> +# GoToSocial {#module-services-gotosocial}
> +
> +[GoToSocial](https://gotosocial.org/) is an ActivityPub social network server, written in Golang.
> +
> +## Service configuration {#modules-services-gotosocial-service-configuration}
> +
> +The following configuration sets up the PostgreSQL as database backend and binds
> +GoToSocial to `127.0.0.1:31337`, expecting to be run behind a HTTP proxy on `gotosocial.example.com`.

```suggestion
GoToSocial to `127.0.0.1:3137`, expecting to be run behind a HTTP proxy on `gotosocial.example.com`.
```
Using such a high port could conflict with other things maybe, we should stick to something below 10k
