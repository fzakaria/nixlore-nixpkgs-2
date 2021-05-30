From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: mention the elapsed time when it times out
Date: Sun, 30 May 2021 16:32:55 +0000
Message-ID: <124972.c851026544@nixpkgs.nixlore.dev>
In-Reply-To: <124972@nixpkgs.nixlore.dev>
References: <124972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124972#issuecomment-851026544
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not _quite_ 900 seconds, though, because it's 900 attempts with a 1s retry interval. If callable takes 5s it could be much longer :P

`</pedant>`

(It's not really relevant, anyway)
