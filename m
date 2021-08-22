From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitwig Studio 4.0.1: can't open gtk file dialog
Date: Sun, 22 Aug 2021 07:11:19 +0000
Message-ID: <133554.c903224966@nixpkgs.nixlore.dev>
In-Reply-To: <133554@nixpkgs.nixlore.dev>
References: <133554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133554#issuecomment-903224966
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two ways to fix:
- Fix the embedded JDK.
- Replace the embedded JDK with `openjdk` package.
