From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: default createLocally to false
Date: Sat, 13 May 2023 21:46:16 +0000
Message-ID: <230888.c1546756073@nixpkgs.nixlore.dev>
In-Reply-To: <230888@nixpkgs.nixlore.dev>
References: <230888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230888#issuecomment-1546756073
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops sorry, forgot about this.

> the release notes still need to be updated

In relation to the latest PR, you mean? IMO [this ](https://github.com/Misterio77/nixpkgs/blob/fddf531c6fa3c769f70a4a0dfc4d886216f0107e/nixos/doc/manual/release-notes/rl-2305.section.md?plain=1#L201)still works even after this PR's changes:

> - [`services.nextcloud.database.createLocally`](#opt-services.nextcloud.database.createLocally) now uses socket authentication and is no longer compatible with password authentication.
>   - If you want the module to manage the database for you, unset [`services.nextcloud.config.dbpassFile`](#opt-services.nextcloud.config.dbpassFile) (and [`services.nextcloud.config.dbhost`](#opt-services.nextcloud.config.dbhost), if it's set).
>   - If your database is external, simply set [`services.nextcloud.database.createLocally`](#opt-services.nextcloud.database.createLocally) to `false`.
>   - If you want to use password authentication **and** create the database locally, you will have to use [`services.mysql`](#opt-services.mysql.enable) to set it up.

It does not mention `createLocally` being the default
