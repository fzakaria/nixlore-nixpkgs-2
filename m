From: "fishy" <fishy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_2-dev: change pname/version to use unstable format
Date: Sun, 03 Jan 2021 23:21:25 +0000
Message-ID: <108270.c753691135@nixpkgs.nixlore.dev>
In-Reply-To: <108270@nixpkgs.nixlore.dev>
References: <108270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108270#issuecomment-753691135
X-GitHub-Login: fishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this! After this is merged I'm still getting upgraded from go-1.15.6 to g-2:

```
$ nix-channel --update && nix-env --dry-run -u
unpacking channels...
(dry run; not doing anything)
upgrading 'go-1.15.6' to 'go-2'
these derivations will be built:
  /nix/store/gsx301g781gdc7fx7nnahkmvfsnlcqri-go-2.drv
```

Is there anything else I need to do (or maybe wait for some other release from nixpkgs-channels repo)?
