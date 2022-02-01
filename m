From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odoo: 15.0.20211029 -> 15.0.20220126
Date: Tue, 01 Feb 2022 15:20:47 +0000
Message-ID: <157689.c1026960097@nixpkgs.nixlore.dev>
In-Reply-To: <157689@nixpkgs.nixlore.dev>
References: <157689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157689#issuecomment-1026960097
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`werkzeug` should be added to `python-packages.nix` (as i.e. `werkzeug_1`) and imported as a normal python package like all the other python dependencies in `odoo`'s `propagatedBuildInputs`.
