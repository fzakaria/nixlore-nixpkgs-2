From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Sun, 14 Feb 2021 14:01:06 +0000
Message-ID: <112682.c778782045@nixpkgs.nixlore.dev>
In-Reply-To: <112682@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#issuecomment-778782045
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For binding to privileged ports (<1024), I have added changes to the hardening section. Listening to these ports only work when I set `PrivateUsers = false`. Maybe this is related to https://github.com/NixOS/nixpkgs/blob/9dfa33f610d53459a538acb4a0a58fea3f5eaddb/nixos/modules/services/security/tor.nix#L1007-L1009
