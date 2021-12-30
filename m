From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-direnv_in_the_nixos-21.11_channel_doesn=E2=80=99t_work_?= =?utf-8?q?with_flakes?=
Date: Thu, 30 Dec 2021 13:51:24 +0000
Message-ID: <147974.c1003037860@nixpkgs.nixlore.dev>
In-Reply-To: <147974@nixpkgs.nixlore.dev>
References: <147974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147974#issuecomment-1003037860
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it was a configuration problem (https://github.com/nix-community/nix-direnv/issues/122). Enabling `programs.direnv.nix-direnv.enableFlakes=true` solved the issue.
