From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.2.0 -> 4.3.1
Date: Thu, 11 Mar 2021 01:41:50 +0000
Message-ID: <115869.c796360086@nixpkgs.nixlore.dev>
In-Reply-To: <115869@nixpkgs.nixlore.dev>
References: <115869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115869#issuecomment-796360086
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/go-acme/lego/releases/tag/v4.3.0

> Warning: a test defined in passthru.tests did not pass

Already broken on master since 2021/01/30. 
https://hydra.nixos.org/build/136070382

Bisected to fccda5aae6659e8abce91503194d618c2bfc6e59
https://github.com/nixos/nixpkgs/pull/108819
