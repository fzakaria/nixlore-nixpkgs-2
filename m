From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs config (e.g. allowUnfree) when using `nix profile`
Date: Tue, 13 Jun 2023 08:19:41 +0000
Message-ID: <101101.c1588788354@nixpkgs.nixlore.dev>
In-Reply-To: <101101@nixpkgs.nixlore.dev>
References: <101101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101101#issuecomment-1588788354
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can work around this by running `NIXPKGS_ALLOW_UNFREE=1 nix profile --impure`

This flag doesn't seem to exist?

```
$ NIXPKGS_ALLOW_UNFREE=1 nix profile --impure install .#
error: unrecognised flag '--impure'
```

Nix 2.15.1
