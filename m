From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: fix mention of reading test logs
Date: Wed, 12 Jan 2022 05:55:02 +0000
Message-ID: <154694.c1010663448@nixpkgs.nixlore.dev>
In-Reply-To: <154694@nixpkgs.nixlore.dev>
References: <154694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154694#issuecomment-1010663448
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested this locally and noticed that `nix-store -l result` can only display local logs, but `nix log $(readlink result)` will happily substitute them. might be worth noting that for access to cached tests, otherwise LGTM
