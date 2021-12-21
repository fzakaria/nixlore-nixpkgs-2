From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidtux: init at 2021-12-16
Date: Tue, 21 Dec 2021 11:05:28 +0000
Message-ID: <150997.c998686413@nixpkgs.nixlore.dev>
In-Reply-To: <150997@nixpkgs.nixlore.dev>
References: <150997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150997#issuecomment-998686413
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps restrict the evaluation just to kernel versions where it should work?  https://hydra.nixos.org/eval/1732493?filter=liquidtux#tabs-new

I'm not sure which way is best; I'd probably go for `meta.broken`, off the top of my head.
