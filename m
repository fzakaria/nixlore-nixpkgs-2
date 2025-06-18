From: "francisdb" <francisdb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup with NixOS causes an cc linker error
Date: Wed, 18 Jun 2025 17:42:46 +0000
Message-ID: <103642.c2985173318@nixpkgs.nixlore.dev>
In-Reply-To: <103642@nixpkgs.nixlore.dev>
References: <103642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103642#issuecomment-2985173318
X-GitHub-Login: francisdb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below was enough for me to fix this issue

```nix
  environment.systemPackages = with pkgs; [
    rustup
    gcc
    ...
  ];
```
