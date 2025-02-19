From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package/module request: Ghostfolio
Date: Wed, 19 Feb 2025 14:22:16 +0000
Message-ID: <153490.c2668802246@nixpkgs.nixlore.dev>
In-Reply-To: <153490@nixpkgs.nixlore.dev>
References: <153490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153490#issuecomment-2668802246
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peperunas please  test the package in #383390

The minimum deployment environment is to start a redis server and a postgresql database.
```
DATABASE_URL='postgresql://ghostfolio:password@127.0.0.1:5432/ghostfolio' ACCESS_TOKEN_SALT=randomsalt JWT_SECRET_KEY=randomjwt ghostfolio
```
You may need to init the db through `prisma db push` and the [schema](https://github.com/ghostfolio/ghostfolio/blob/main/prisma/schema.prisma).
