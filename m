From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Remove algorithms that do MAC-then-encrypt
Date: Tue, 16 May 2023 12:26:24 +0000
Message-ID: <231165.c1549566227@nixpkgs.nixlore.dev>
In-Reply-To: <231165@nixpkgs.nixlore.dev>
References: <231165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231165#issuecomment-1549566227
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we backport this, other OS's/applications interacting with a NixOS sshd (which is my usecase) will stil remain broken. Adding a changelog entry as suggested above seems like a good idea at least.
