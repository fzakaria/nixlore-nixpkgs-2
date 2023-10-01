From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Sun, 01 Oct 2023 08:17:13 +0000
Message-ID: <247037.c1742001302@nixpkgs.nixlore.dev>
In-Reply-To: <247037@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#issuecomment-1742001302
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this work! 

I've copy-pasted the module code to config for installation of my new network-presence (low performance) machine in https://github.com/kravemir/nixos-config/commit/7b5a0fe9a8016fba355053d3b1cfa75305e92628, and it works successfully.

Is there any expectation when this PR will be merged into nixpkgs?

EDIT: in above commit I accidentally removed `wantedBy`, because I was troubleshooting why I can't connect, so it wasn't exact copy paste. The cause of connectivity issue was, that I didn't use correct port in clevis commands. Fix of above commit is in https://github.com/kravemir/nixos-config/commit/7eff523a3efd4400fe20f58bd1208a783453d3e3. Just stating, if someone notices the difference.
