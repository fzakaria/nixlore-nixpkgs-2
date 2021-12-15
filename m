From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: 3.4.3 -> 3.5.0
Date: Wed, 15 Dec 2021 20:50:59 +0000
Message-ID: <147742.c995203507@nixpkgs.nixlore.dev>
In-Reply-To: <147742@nixpkgs.nixlore.dev>
References: <147742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147742#issuecomment-995203507
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get it to work. But it would seem like poetry2nix upstream already supports your case: https://github.com/nix-community/poetry2nix/blob/2ab5f606d30b042228241f400314067aa9a609af/overrides.nix#L784

I do appreciate the compatibility concern myself when it comes to reasonable overrides. The upstream claims to have a reason for not writing to setup.cfg anymore:
https://github.com/matplotlib/matplotlib/commit/93b5c0fb08b5426623fa3927a515eaec0aac0c36
