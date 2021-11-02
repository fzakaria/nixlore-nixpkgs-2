From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper produces wrapper script with bad interpreter?
Date: Tue, 02 Nov 2021 18:37:22 +0000
Message-ID: <143323.c958027072@nixpkgs.nixlore.dev>
In-Reply-To: <143323@nixpkgs.nixlore.dev>
References: <143323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143323#issuecomment-958027072
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 version `GLIBC_2.33' not found (required by /nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash)
 ```
 
 Generally this is because an older version of glibc is loaded by your system, then the binary wants the version that it was built against.
