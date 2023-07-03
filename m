From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add wrapper
Date: Mon, 03 Jul 2023 10:10:10 +0000
Message-ID: <241119.c1617799978@nixpkgs.nixlore.dev>
In-Reply-To: <241119@nixpkgs.nixlore.dev>
References: <241119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241119#issuecomment-1617799978
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anyone is interested in the impacts of the wrapper in derivation size:
> 
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-241119]$ nix path-info -Sh ./results/babashka
> /nix/store/yk88wjbp7afsw4vrfqr3n5qnyd06gbn6-babashka-1.3.181	1020.9M
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-241119]$ nix path-info -Sh ./results/babashka-unwrapped
> /nix/store/3lg2dnnvsav7lm229cidgzyrynqv0b78-babashka-unwrapped-1.3.181	111.5M
> ```

Adding java doesn't help:
```
/nix/store/20p0j42kgzq6ch4a5450npzz7hp3asma-openjdk-17.0.7+7	 928.3M
```
