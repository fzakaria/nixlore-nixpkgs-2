From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odoo: 15.0.20211029 -> 15.0.20220126
Date: Sun, 15 May 2022 04:00:29 +0000
Message-ID: <157689.c1126854202@nixpkgs.nixlore.dev>
In-Reply-To: <157689@nixpkgs.nixlore.dev>
References: <157689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157689#issuecomment-1126854202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only proper way to do is is `packageOverrides`: https://nixos.org/manual/nixpkgs/unstable/#faq
Otherwise you'll end up with multiple versions of Werkzeug in one environment.
Fixed in https://github.com/NixOS/nixpkgs/pull/173090
