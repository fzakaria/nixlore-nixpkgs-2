From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Mon, 29 Nov 2021 14:49:51 +0000
Message-ID: <147015.c981705286@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#issuecomment-981705286
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mod_itk` isn't named `mpm_something` so we can't just fit it into the `cfg.mpm` type as-is.

The module name is misleading when you expect the `.so to match. This module in fact does fit :+1:
```
> tree /nix/store/4440p01sxyxxi52pvzh3kwnpb8z27drc-mod_itk-2.4.7-04                                                                                
/nix/store/4440p01sxyxxi52pvzh3kwnpb8z27drc-mod_itk-2.4.7-04
└── modules
    └── mpm_itk.so
```


> I would appreciate if you could fit it in the way you had in mind.

Definitely. Please integrate [this code](https://github.com/NixOS/nixpkgs/compare/master...aanderse:nixos/httpd-itk?expand=1) into your PR. @karantan - are you able to test please?
