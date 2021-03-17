From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode*: add libxshmfence to buildInputs
Date: Wed, 17 Mar 2021 09:26:16 +0000
Message-ID: <116553.c800931321@nixpkgs.nixlore.dev>
In-Reply-To: <116553@nixpkgs.nixlore.dev>
References: <116553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116553#issuecomment-800931321
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'd need to have a public binary with this code first.

My current testing case had `src` is pointing to a binary I built together manually, outside a Nix build, due to a pure vscode build inside nix being a bit out of reach.
