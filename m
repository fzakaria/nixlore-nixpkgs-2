From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.21.1ubuntu2.1 -> 1.21.21ubuntu1
Date: Thu, 17 Nov 2022 15:03:23 +0000
Message-ID: <198859.c1318768034@nixpkgs.nixlore.dev>
In-Reply-To: <198859@nixpkgs.nixlore.dev>
References: <198859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198859#issuecomment-1318768034
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a problem with `dpkg` on darwin, it tries to use system `tar` (and `grep`,  maybe something else) and fails with `tar: Option --warning=no-timestamp is not supported`. Could you please wrap it to use proper `tar` from nixpkgs?
