From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.hy: 1.0a3 -> 1.0a4; hy: replace it with python3Packages.hy; hyrule: init at 0.1
Date: Tue, 03 May 2022 21:13:40 +0000
Message-ID: <171432.c1116663708@nixpkgs.nixlore.dev>
In-Reply-To: <171432@nixpkgs.nixlore.dev>
References: <171432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171432#issuecomment-1116663708
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With commit [24c9621](https://github.com/NixOS/nixpkgs/pull/171432/commits/24c96215cc7902dc72ea712ac8e4c64b545bf126) this works:

```
Welcome to Nix 2.4. Type :? for help.

nix-repl> :lf ./
Added 16 variables.

nix-repl> legacyPackages.x86_64-linux.hy.withPackages (ps: with ps; [ pytest ])
«derivation /nix/store/748nk43sfswh1i8d9jjl0rb647j7hx0f-python3.9-hy-1.0a4.drv»
```

In `master`:

```
❯ nix repl
Welcome to Nix 2.4. Type :? for help.

nix-repl> :lf ./
Added 16 variables.

nix-repl> legacyPackages.x86_64-linux.hy.withPackages (ps: with ps; [ pytest ])
«derivation /nix/store/62b9124kh079v3jr1sngh7hglyz6cfrw-hy-1.0a1.drv»
```
