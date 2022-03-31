From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3: don't patch out -Wl,-stack_size,1000000"
Date: Thu, 31 Mar 2022 18:22:41 +0000
Message-ID: <166516.c1084952082@nixpkgs.nixlore.dev>
In-Reply-To: <166516@nixpkgs.nixlore.dev>
References: <166516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166516#issuecomment-1084952082
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, `python310` does build for me on `aarch64-darwin` with the commit reverted:
> 
> ```
> ~/C/nixpkgs on revert-c7c3187 
> ❯ nix run .#python310 -- --version
> Python 3.10.3
> ```
> 
> I'll check on the config for `python` for various distributions on macOS now.

Okay, I misremembered, you need to also revert the 49a0059a59a950c9261325fad14a2f905f53036d to trigger the bug.
