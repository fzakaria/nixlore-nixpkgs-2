From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: don't move pam files on Darwin
Date: Thu, 11 Jun 2020 18:08:38 +0000
Message-ID: <90139.c642846801@nixpkgs.nixlore.dev>
In-Reply-To: <90139@nixpkgs.nixlore.dev>
References: <90139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90139#issuecomment-642846801
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now at least the x86_64 linux have passed, but there's an error for aarch64 Linux though it doesn't seem related... The Darwin build seems to hang now for too long, so let's:

@GrahamcOfBorg build mariadb
