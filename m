From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: Diffing NixOS systems
Date: Tue, 11 Oct 2022 22:49:34 +0000
Message-ID: <190033.c1275368485@nixpkgs.nixlore.dev>
In-Reply-To: <190033@nixpkgs.nixlore.dev>
References: <190033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190033#issuecomment-1275368485
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As another alternative to "nix-diff", one of the reasons I implemented [nix-tree](https://github.com/utdemir/nix-tree) was this problem. It still diffs the system closure rather than the configuration, but I find its output more manageable than `nix-diff`.
