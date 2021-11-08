From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: add liburing
Date: Mon, 08 Nov 2021 22:25:25 +0000
Message-ID: <145117.c963631306@nixpkgs.nixlore.dev>
In-Reply-To: <145117@nixpkgs.nixlore.dev>
References: <145117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145117#issuecomment-963631306
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, lets maybe not do this: https://mariadb.com/kb/en/mariadb-1065-release-notes/

> Linux after kernel version 5.10 has a io-uring regression causing a write to storage to be lost, or not acknowledged
