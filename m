From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mysql: harden default configuration
Date: Wed, 16 Feb 2022 20:32:56 +0000
Message-ID: <160310.c1042238737@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310#issuecomment-1042238737
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I went down the strange rabbit hole of MySQL installations security, and implemented two more options -- to remove default `test` database with full access from any user, and to remove default anonymous users.

Does this work with all variants of `mysql` and `mariadb` that we support? Why don't we just have the user run `mysql_secure_installation` instead of hoping that we are correctly recreating it for all versions of the software we support?

> Bind to localhost, not to all interfaces

I feel like this used to be the case a few years ago... thanks for making that change 👍
