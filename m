From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Fri, 17 Dec 2021 09:25:03 +0000
Message-ID: <142282.rc771229990@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r771229990
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-state-management.section.md b/nixos/doc/manual/development/systemd-state-management.section.md
> @@ -0,0 +1,24 @@
> [...]
> +
> +### Database connection {#sec-systemd-state-management-database-connection}
> +
> +Most databases have 2 modes of connection, over TCP or over Unix socket. Connecting over a unix socket can provide 2 advantages
> +- 30% performance improvement as packets don't need to be encoder over TCP
> +- The default authentication mode postgres on unix sockets is just with the user name. This will remove the need to manage the password secret
> +
> +Therefore the default for database connection for services is recommended to be with a unix socket. For postgres for example, the `host` needs to start with a `/`.

```suggestion
Therefore the recommended default for database connections for services is a unix socket. With postgres for example, `host` needs to start with a `/`.
```
