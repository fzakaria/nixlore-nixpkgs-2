From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Mon, 13 Sep 2021 09:35:17 +0000
Message-ID: <128749.c918012759@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-918012759
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The weird thing in that derivation is that it does not get garbage collected and
```
❯ nix-store --query --roots /nix/store/mmds1ld337i6j4mkxsnlhcxbkgasmdml-source-node_modules
{censored} -> /nix/store/mmds1ld337i6j4mkxsnlhcxbkgasmdml-source-node_modules
```
(that could be potentially related to just my nix-daemon crashing, so probaly not relevant)
