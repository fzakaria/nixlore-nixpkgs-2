From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to use the nix node SDK for pulumi ?
Date: Wed, 29 Mar 2023 12:14:02 +0000
Message-ID: <218815.c1488490038@nixpkgs.nixlore.dev>
In-Reply-To: <218815@nixpkgs.nixlore.dev>
References: <218815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218815#issuecomment-1488490038
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @teto ,

I would assume it is supposed to be used like:
```nix
pulumi.withPackages (ps: [ ps.pulumi-language-nodejs ]) 
```
