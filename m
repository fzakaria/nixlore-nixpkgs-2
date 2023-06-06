From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Tue, 06 Jun 2023 00:10:34 +0000
Message-ID: <234859.c1577714511@nixpkgs.nixlore.dev>
In-Reply-To: <234859@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#issuecomment-1577714511
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest push fixed a few typos. Even with man pages enabled, it wasn’t installing any of them because the check for `$sourcePath` was missing the leading `$`. It also needed to properly access the `${source}` and `${target}` in the function to link the man pages.
