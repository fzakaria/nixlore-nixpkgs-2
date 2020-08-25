From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb/mysql permission denied
Date: Tue, 25 Aug 2020 06:28:31 +0000
Message-ID: <96166.c679829858@nixpkgs.nixlore.dev>
In-Reply-To: <96166@nixpkgs.nixlore.dev>
References: <96166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96166#issuecomment-679829858
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kloenk what version of `mariadb` are you running? Can you please paste the actual error output from `journald`? See the [release notes](https://github.com/NixOS/nixpkgs/commit/806253800ba72152e9f12c9f2fd1e97a3ebecbe8#diff-43de86228df91216c5cfc9446cb041fe) because this may be the solution to your problem.

I did this yesterday already, but without seeing the release notes. So while executing it, it just created a warning, because the user already existed. But know it works. Don't really know why it works now.
