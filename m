From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby on aarch64-darwin retains two versions of libobjc
Date: Sat, 08 Oct 2022 00:23:27 +0000
Message-ID: <194998.c1272175438@nixpkgs.nixlore.dev>
In-Reply-To: <194998@nixpkgs.nixlore.dev>
References: <194998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194998#issuecomment-1272175438
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it appears so:
```
[17:23:08] jon@Jonathans-Mac-mini ~/projects/nixpkgs (staging-next)
$ nix-store -q --requisites ./result | grep libobjc
/nix/store/jzid7pfrhv6gpiwqbx6763v0g9c3bdzb-libobjc-11.0.0
```
