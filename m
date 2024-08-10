From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode is set as default for 'inode/directory'. This cannot be configured otherwise
Date: Sat, 10 Aug 2024 17:07:21 +0000
Message-ID: <259239.c2282212170@nixpkgs.nixlore.dev>
In-Reply-To: <259239@nixpkgs.nixlore.dev>
References: <259239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259239#issuecomment-2282212170
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering I use vscodium (a vscode fork, which has the same behaviour in this scenario) daily without having such issues, as I set my default handler for directories to be Thunar, and do so _without changing the packaging for vscodium_.

```
$ xdg-mime query default inode/directory
thunar.desktop
```

Misconfiguration is user error, and not a bug.
