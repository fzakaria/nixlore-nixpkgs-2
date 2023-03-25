From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow unfree packages with `nix shell`
Date: Sat, 25 Mar 2023 20:02:17 +0000
Message-ID: <166220.c1483910461@nixpkgs.nixlore.dev>
In-Reply-To: <166220@nixpkgs.nixlore.dev>
References: <166220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166220#issuecomment-1483910461
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error message already contains

```
a) To temporarily allow unfree packages, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_UNFREE=1

 Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
 (Flake) command, `--impure` must be passed in order to read this
 environment variable.
 ```
 
 anything else should be discussed in nix instead of nixpkgs
 
 `legacyPackages.withUnfree` would probably cause a performance impact
