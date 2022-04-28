From: "joshrule" <joshrule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Thu, 28 Apr 2022 16:27:14 +0000
Message-ID: <169729.c1112411732@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1112411732
X-GitHub-Login: joshrule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error:

```
$ nix-info -m
- system: `"x86_64-linux"`
- host os: `Linux 5.16.12, NixOS, 22.05 (Quokka), 22.05pre358986.062a0c5437b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.6.1`
- channels(rule): `"home-manager, nixos"`
- channels(root): `"nixos, nixos-hardware"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

Any workarounds?
