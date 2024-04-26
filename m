From: "ErinvanderVeen" <ErinvanderVeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gephi can't initialize graph window
Date: Fri, 26 Apr 2024 12:52:38 +0000
Message-ID: <202025.c2079332426@nixpkgs.nixlore.dev>
In-Reply-To: <202025@nixpkgs.nixlore.dev>
References: <202025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202025#issuecomment-2079332426
X-GitHub-Login: ErinvanderVeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, less hacky, use nixGL:

```fish
nix shell nixpkgs#gephi
nix run github:nix-community/nixGL --impure -- gephi
```
