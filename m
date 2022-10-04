From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: drop warnings to improve evaluation time
Date: Tue, 04 Oct 2022 09:42:05 +0000
Message-ID: <193706.c1266679362@nixpkgs.nixlore.dev>
In-Reply-To: <193706@nixpkgs.nixlore.dev>
References: <193706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193706#issuecomment-1266679362
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: I think these warnings are useful. We shouldn't be dropping warnings that alert users of footguns, just because Nix Evaluation is slow.

@SuperSandro2000 can you check if the proposal from @Profpatsch helps?
