From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper produces wrapper script with bad interpreter?
Date: Thu, 28 Oct 2021 11:04:34 +0000
Message-ID: <143323.c953739923@nixpkgs.nixlore.dev>
In-Reply-To: <143323@nixpkgs.nixlore.dev>
References: <143323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143323#issuecomment-953739923
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ vim src/main.rs 
/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash: /nix/store/kpwq2xrpygvsa65xxi0mz7wryg56iwdc-glibc-multi-2.32-48/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash)
```

I suppose this is the same issue...
