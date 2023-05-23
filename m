From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Tue, 23 May 2023 06:42:22 +0000
Message-ID: <232862.rc1201613049@nixpkgs.nixlore.dev>
In-Reply-To: <232862.rc1200954725@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev> <232862.rc1200954725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#discussion_r1201613049
X-GitHub-Login: misuzu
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

Fixed!
