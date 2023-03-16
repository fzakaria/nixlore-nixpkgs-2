From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_python3Packages.bcrypt_4.0.0_=E2=86=92_4.0.?= =?utf-8?q?1?=
Date: Thu, 16 Mar 2023 15:02:18 +0000
Message-ID: <221492.c1472151913@nixpkgs.nixlore.dev>
In-Reply-To: <221492@nixpkgs.nixlore.dev>
References: <221492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221492#issuecomment-1472151913
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you tell me what nixpkgs version you are using? `nix-info -m`

On master home-assistant builds just fine, with bcrypt at 4.0.0, because we do in fact relax its constraints a bit.

```
Added 18552 variables.
nix-repl> home-assistant.python.pkgs.bcrypt
«derivation /nix/store/044cr7v736265qjiq2b3vc7r7hxbaqfd-python3.10-bcrypt-4.0.0.drv»
