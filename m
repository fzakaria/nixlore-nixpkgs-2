From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1: init at 1.4.48
Date: Tue, 09 May 2023 23:12:28 +0000
Message-ID: <230967.c1541003677@nixpkgs.nixlore.dev>
In-Reply-To: <230967@nixpkgs.nixlore.dev>
References: <230967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230967#issuecomment-1541003677
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm saying that applications using these libraries need to override sqlalchemy in their python package set. And yes, they are basically `broken = lib.versionAtLeast sqlalchemy "2.0"`. They are indeed broken for direct use as a library I'm afraid.
