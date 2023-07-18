From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: clean up and add dynamic boost
Date: Tue, 18 Jul 2023 19:20:14 +0000
Message-ID: <244060.c1640857432@nixpkgs.nixlore.dev>
In-Reply-To: <244060@nixpkgs.nixlore.dev>
References: <244060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244060#issuecomment-1640857432
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Questions: should I be using lib.mdDoc and lib.options.mkPackageOptionMD here or not?

I think you should use the `MD` variants because it makes backporting changes to the stable much easier and has no harm.
