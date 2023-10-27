From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Fri, 27 Oct 2023 14:41:52 +0000
Message-ID: <158513.c1783035229@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#issuecomment-1783035229
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the pwquality stuff needs to actually be moved into pamOpts it can be applied service by service :thinking:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/security/pam.nix#L97

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/shadow.nix#L190-L216

cc @Majiir for guidance
