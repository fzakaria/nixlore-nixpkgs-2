From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: drop warnings to improve evaluation time
Date: Tue, 04 Oct 2022 19:32:51 +0000
Message-ID: <193706.c1267486342@nixpkgs.nixlore.dev>
In-Reply-To: <193706@nixpkgs.nixlore.dev>
References: <193706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193706#issuecomment-1267486342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just because Nix Evaluation is slow.

They are not just slow, they use almost 40% of the evaluation time when not rebuilding any changes.

I'll post the next flamegraph I have.
