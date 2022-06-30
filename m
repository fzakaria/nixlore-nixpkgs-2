From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mynewt-newt: 1.7.0 -> 1.10.0
Date: Thu, 30 Jun 2022 11:26:58 +0000
Message-ID: <178664.c1171100711@nixpkgs.nixlore.dev>
In-Reply-To: <178664@nixpkgs.nixlore.dev>
References: <178664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178664#issuecomment-1171100711
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the darwin build has a regression :eyes: 
https://hydra.nixos.org/job/nixpkgs/trunk/mynewt-newt.x86_64-darwin

It will also be nice to remove the unused `fetchpatch` from args (line 1)
