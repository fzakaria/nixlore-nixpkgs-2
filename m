From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: specialisation + flakes results in infinite recursion
Date: Wed, 23 Mar 2022 23:40:31 +0000
Message-ID: <97255.c1076922216@nixpkgs.nixlore.dev>
In-Reply-To: <97255@nixpkgs.nixlore.dev>
References: <97255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97255#issuecomment-1076922216
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for information to everyone who comes here because they try to create specialised configs in flakes, if you use `extraArgs` (I did to inject home-manager) then it should be possible to replace it with an inline module like explained here:
https://discourse.nixos.org/t/accessing-flake-outputs-in-the-flake-itself/14662/6

Using `extraArgs` will result in an "attributes missing" error
