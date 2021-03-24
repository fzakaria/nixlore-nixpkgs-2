From: "Poetastrophe" <Poetastrophe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord requires upgrade to 0.0.12
Date: Wed, 24 Mar 2021 12:20:39 +0000
Message-ID: <97828.c805776301@nixpkgs.nixlore.dev>
In-Reply-To: <97828@nixpkgs.nixlore.dev>
References: <97828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97828#issuecomment-805776301
X-GitHub-Login: Poetastrophe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zakkor Yea or if you manage discord with Home-manager you can do something like
```nix
let
  unstable = import  <nixos-unstable> {}; #Or however bleeding edge you wanna be.
in
{
#...
home.packages = with pkgs; [
unstable.discord
];
#...
}
```
