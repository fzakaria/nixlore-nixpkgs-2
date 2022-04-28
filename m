From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.SubStrictDecl: init at 0.005
Date: Thu, 28 Apr 2022 14:24:19 +0000
Message-ID: <170416.c1112271828@nixpkgs.nixlore.dev>
In-Reply-To: <170416@nixpkgs.nixlore.dev>
References: <170416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170416#issuecomment-1112271828
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ uname -sm
Darwin arm64

❯ nix-shell -p 'perl.withPackages (p: [p.SubStrictDecl])' -I nixpkgs=.
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring

[nix-shell:~/src/nixos/nixpkgs]$ perl -MSub::StrictDecl
```

Looks good
