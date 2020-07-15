From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: fix extraConf configuration option
Date: Wed, 15 Jul 2020 17:24:27 +0000
Message-ID: <93171.c658897751@nixpkgs.nixlore.dev>
In-Reply-To: <93171@nixpkgs.nixlore.dev>
References: <93171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93171#issuecomment-658897751
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this hard? This option is of type `types.lines`, so you can simply append additional config like this:

``` nix
{
  services.printing.extraConf = ''
    # additional cfg
  '';
}
```
