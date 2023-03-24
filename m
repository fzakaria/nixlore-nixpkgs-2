From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow unfree packages with `nix shell`
Date: Fri, 24 Mar 2023 18:23:03 +0000
Message-ID: <166220.c1483235169@nixpkgs.nixlore.dev>
In-Reply-To: <166220@nixpkgs.nixlore.dev>
References: <166220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166220#issuecomment-1483235169
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now a workaround is to use

```
$ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#yourpackage
```
