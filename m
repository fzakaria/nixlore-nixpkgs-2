From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.2.0 -> 4.3.1
Date: Thu, 11 Mar 2021 21:10:56 +0000
Message-ID: <115869.c797051329@nixpkgs.nixlore.dev>
In-Reply-To: <115869@nixpkgs.nixlore.dev>
References: <115869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115869#issuecomment-797051329
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/go-acme/lego/releases/tag/v4.3.0
> 
> > Warning: a test defined in passthru.tests did not pass
> 
> Already broken on master since 2021/01/30.
> https://hydra.nixos.org/build/136070382
> 
> Bisected to [fccda5a](https://github.com/NixOS/nixpkgs/commit/fccda5aae6659e8abce91503194d618c2bfc6e59)
> #108819

Yeah this is already tracked in #114751. I will look into it ASAP
