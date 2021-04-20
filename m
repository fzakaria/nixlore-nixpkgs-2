From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Tue, 20 Apr 2021 17:31:03 +0000
Message-ID: <119966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://discourse.nixos.org/t/contributor-retention/12412/77?u=blaggacao

> From a drive-by contributor perspective, I can imagine how this could have massive impact:
>
>  - numtide/devshell 1 (with friendly useful MOTD!)
>  - started up with nix develop
>  - with a decent and well organized set of commands (not more than X)
>  - and also some templates per language / framework
>  - so that I can do something around the lines of nix-tmpl goModule > folder/default.nix
>  - and of course other shift-left amenities such as nixpkgs-review
>
> Regulars within every package subsystem would be encouraged to keep their templates up to date according to latest best practices, so they can also save on chore tasks / reviews.

stripped down to:

> The good thing: we could start with a devshell that incorporates and wires up the obvious parts, such as nixpkgs-fmt, nixpkgs-review.

#### Current look & feel:

```console
$ nix develop
🔨 Welcome to nixpkgs

[general commands]

  menu    - prints this menu

[linters]

  evalnix - Check Nix parsing
  fmt     - Check Nix formatting

[nixpkgs]$
```

#### Other low hanging fruits:

- [git hooks](https://github.com/xoe-labs/nixpkgs/pull/3/files)
- [github cli](https://github.com/xoe-labs/nixpkgs/pull/4)
- ... ? &larr; please, make your suggestions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119966
base-commit: 4f8cfd1c2e307576c7a88934e1ff42a8d46388f5
