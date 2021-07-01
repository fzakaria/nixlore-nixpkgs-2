From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Thu, 01 Jul 2021 18:36:42 +0000
Message-ID: <95903.c872465071@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-872465071
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix 2.1.13 was released so installation should be simple as:

@domenkozar I am failing to install 2.1.13 for arm using your instructions. Checking the shell script I don't see arm supported yet:



```
# https://nixos.org/nix/install
...
    Darwin.x86_64) system=x86_64-darwin; hash=81cc3f2d5b06162b43a4695b37952ef569318d44c999558b8c54a925bab24ded;;
    # eventually maybe: system=arm64-darwin; hash=@binaryTarball_arm64-darwin@;;
    Darwin.arm64) system=x86_64-darwin; hash=81cc3f2d5b06162b43a4695b37952ef569318d44c999558b8c54a925bab24ded;;
...
```

And a quick look to the releases seems to confirm arm isn't supported yet: https://releases.nixos.org/?prefix=nix/nix-2.3.13/
