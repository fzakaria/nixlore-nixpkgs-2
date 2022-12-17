From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yubioath-flutter` creates a `desktop` entry on `~/.local/share/applications` at build time
Date: Sat, 17 Dec 2022 13:24:40 +0000
Message-ID: <206532.c1356264061@nixpkgs.nixlore.dev>
In-Reply-To: <206532@nixpkgs.nixlore.dev>
References: <206532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206532#issuecomment-1356264061
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this: running

```
$ nix-shell -p yubioath-flutter --run authenticator
```

results in no observable change in my $HOME/.local/share/applications.

How are you installing this? nix-env? home-manager?
