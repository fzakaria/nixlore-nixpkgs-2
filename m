From: "herrmoltke" <herrmoltke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: scli
Date: Tue, 22 Jun 2021 15:14:55 +0000
Message-ID: <120615.c866072873@nixpkgs.nixlore.dev>
In-Reply-To: <120615@nixpkgs.nixlore.dev>
References: <120615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120615#issuecomment-866072873
X-GitHub-Login: herrmoltke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure where the issue is, but `scli` immediately segfaults whenever I run it with any combination of subcommands:

```
> scli
fish: “scli” terminated by signal SIGSEGV (Address boundary error)
```

The same thing also happens with `scli`'s dependency, `signal-cli`.

NB: I am using the hardened Linux kernel.
