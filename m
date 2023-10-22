From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: add keyScript option
Date: Sun, 22 Oct 2023 14:51:57 +0000
Message-ID: <251715.r1691447386@nixpkgs.nixlore.dev>
In-Reply-To: <251715@nixpkgs.nixlore.dev>
References: <251715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251715#pullrequestreview-1691447386
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for this kind of change we need a NixOS test. I'd at least try to write something that test basic functionality, and one that test the fallback on password. 
You can find inspiration in the `installer.nix` test or in what we've done for clevis: #257525
