From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] mariadb: 10.4.15 -> 10.4.17
Date: Sun, 10 Jan 2021 22:21:30 +0000
Message-ID: <104284.c757554248@nixpkgs.nixlore.dev>
In-Reply-To: <104284@nixpkgs.nixlore.dev>
References: <104284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104284#issuecomment-757554248
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This release introduced an InnoDB data corruption bug (MDEV-24096). If any InnoDB tables contain indexed virtual columns or unique indexes on BLOB or TEXT columns, any InnoDB tables or tablespaces may become irrepairably corrupted.

Happy we didn't jump on the 10.4.16 release then.
