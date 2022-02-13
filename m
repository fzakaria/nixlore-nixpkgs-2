From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs: integrate macport into generic drv
Date: Sun, 13 Feb 2022 12:03:11 +0000
Message-ID: <155360.c1038058050@nixpkgs.nixlore.dev>
In-Reply-To: <155360@nixpkgs.nixlore.dev>
References: <155360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155360#issuecomment-1038058050
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I just tried using the exact same `fetchurl` string again but I still get eval errors. How the hell did it work before and why doesn't it work anymore?

The same ftp server is also used with fetchTarball inside the drv and the eval checks don't complain about that when I comment out the problematic patches fetcher.

What gives?
