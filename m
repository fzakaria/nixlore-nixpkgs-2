From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Fri, 17 Dec 2021 09:26:31 +0000
Message-ID: <142282.rc771231028@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r771231028
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-state-management.section.md b/nixos/doc/manual/development/systemd-state-management.section.md
> @@ -0,0 +1,24 @@
> [...]
> +
> +### Database initialisation {#sec-systemd-state-management-database-initialisation}
> +
> +To initialise a database that a service depends on, it's customary to create another systemd service that will be `partOf` your main service.
> +The initialisation service should be run by the database superuser so as not to require sudo.
> +Typically it will involve creating the database and the user.
> +There will be a step to see if the database is already created.
> +That check is best implemented by going throug the created tables and exiting if the table already exists.

```suggestion
That check is best implemented by going through the created tables and exiting if the table already exists.
```
