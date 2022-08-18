From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: unify initrd fstab generation logic with system fstab
Date: Thu, 18 Aug 2022 17:42:02 +0000
Message-ID: <186163.c1219761952@nixpkgs.nixlore.dev>
In-Reply-To: <186163@nixpkgs.nixlore.dev>
References: <186163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186163#issuecomment-1219761952
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reorganized this PR to unify the fstab generation logic rather than just duplicating the code over

I don't completely like how I ended up having to approach it (and it's a bit hacky), but after mulling it for a few days I decided to just push it to get review/feedback on this approach from people more knowledgeable on this than myself

Could anyone provide feedback on if this is a reasonable solution to the problem, and if not, how it could be adjusted?
