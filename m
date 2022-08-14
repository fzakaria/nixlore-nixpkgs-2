From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sun, 14 Aug 2022 12:00:22 +0000
Message-ID: <161805.c1214354185@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1214354185
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, okay, no errors *in the latest invocation*. It restarts multiple times, and in first few whines about not being able to access yarn.
```
Aug 14 15:38:43 yuna outline-start[891158]: {"level":"warn","message":"Command failed: yarn sequelize db:migrate:status --env=production-ssl-disabled\n/bin/sh: line 1: yarn: command not found\n"}
```
After giving it yarn, it starts complaining about not being able to access packages from node_modules (namely sequelize).
