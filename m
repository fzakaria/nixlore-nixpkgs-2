From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gremlin-server: init at 3.5.2
Date: Sun, 20 Feb 2022 10:46:29 +0000
Message-ID: <160452.c1046209797@nixpkgs.nixlore.dev>
In-Reply-To: <160452@nixpkgs.nixlore.dev>
References: <160452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160452#issuecomment-1046209797
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could have factorized the console and server derivation code into a `common.nix` file. I'm however wondering if nixpkgs-update would be then able to update them.
