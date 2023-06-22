From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: raise default `vm.max_map_count` to 1048576
Date: Thu, 22 Jun 2023 13:12:44 +0000
Message-ID: <238459.c1602617127@nixpkgs.nixlore.dev>
In-Reply-To: <238459@nixpkgs.nixlore.dev>
References: <238459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238459#issuecomment-1602617127
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me the line does not appear to be necessary because the default was raised and won't be lowered. so shouldn't redundant settings be removed
Did the same(though they were tests) in https://github.com/NixOS/nixpkgs/commit/54ece050b8ff6ce12a665832b2c83bfd925ce8a3

added the line back https://github.com/NixOS/nixpkgs/commit/ed55524562e14131250b8362f47ccfe2d6e5a328
