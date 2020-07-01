From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bully: 1.1 -> 1.4-00
Date: Wed, 01 Jul 2020 14:52:43 +0000
Message-ID: <91386.c652466632@nixpkgs.nixlore.dev>
In-Reply-To: <91386@nixpkgs.nixlore.dev>
References: <91386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91386#issuecomment-652466632
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg the `openssl` attr is overridden in `all-packages.nix`:

``` nix
{
 # ...

  bully = callPackage ../tools/networking/bully {
    openssl = openssl_1_0_2;
  };
}
```
