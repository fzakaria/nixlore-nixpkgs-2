From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: 17.4.3 -> 18.1.4
Date: Thu, 29 Jun 2023 19:21:18 +0000
Message-ID: <240549.c1613676178@nixpkgs.nixlore.dev>
In-Reply-To: <240549@nixpkgs.nixlore.dev>
References: <240549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240549#issuecomment-1613676178
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

of course ofborg won't eval/build nonfree derivations... i will left it at this. if anyone's interested, please, pick it up.

https://github.com/NixOS/nixpkgs/pull/240549/checks?check_run_id=14664185468

 OfBorg / davinci-resolve, davinci-resolve.passthru.tests on x86_64-linux 
```
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.

Cannot nix-instantiate `davinci-resolve.passthru.tests' because:
error: attribute 'tests' in selection path 'davinci-resolve.passthru.tests' not found
```
