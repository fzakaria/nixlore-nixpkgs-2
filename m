From: "Nate-Wilkins" <Nate-Wilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run webpack
Date: Sat, 02 Mar 2024 16:37:54 +0000
Message-ID: <230090.c1974846181@nixpkgs.nixlore.dev>
In-Reply-To: <230090@nixpkgs.nixlore.dev>
References: <230090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230090#issuecomment-1974846181
X-GitHub-Login: Nate-Wilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work for me.

```
nix-shell -p nodePackages.npm nodePackages.webpack-cli --command webpack-cli
```
