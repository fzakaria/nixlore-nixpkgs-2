From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs config (e.g. allowUnfree) when using `nix profile`
Date: Mon, 19 Jun 2023 13:53:54 +0000
Message-ID: <101101.c1597235078@nixpkgs.nixlore.dev>
In-Reply-To: <101101@nixpkgs.nixlore.dev>
References: <101101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101101#issuecomment-1597235078
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch `--impure` is an argument of `install`, not `profile`. Try it like this:

```
NIXPKGS_ALLOW_UNFREE=1 nix profile install --impure .#
```
