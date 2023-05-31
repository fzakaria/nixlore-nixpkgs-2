From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby - gems are incompatible with other patch-level versions of ruby
Date: Wed, 31 May 2023 10:04:47 +0000
Message-ID: <225012.c1569890684@nixpkgs.nixlore.dev>
In-Reply-To: <225012@nixpkgs.nixlore.dev>
References: <225012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225012#issuecomment-1569890684
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings !
@jdelStrother your solution is actually pretty neat !

The underlying issue is itself is pretty obvious, as non nix build systems have certain expectations about paths which don't hold true in nix

if you use gems from nix ( either via nixpkgs or bundix) you are not going to have those issues

here is example of using gems via bundix
https://nixos.org/manual/nixpkgs/stable/#developing-with-ruby
