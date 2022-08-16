From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Tue, 16 Aug 2022 19:29:22 +0000
Message-ID: <186536.c1217070101@nixpkgs.nixlore.dev>
In-Reply-To: <186536@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#issuecomment-1217070101
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you elaborate how you ran/installed `nixos-generate` then? We got the same `virt-viewer` though. I did `nix run github:nix-community/nixos-generators -- -f vm -c test.nix -I nixpkgs=../my_nixpkgs`. I'm not sure you specified the commit of nixpkgs to use correctly, given that their documentation specifically mentions the `-I` flag. But you must have gotten something close or the module would not have existed...?
