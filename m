From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: drop an option that seems no longer supported
Date: Tue, 19 Jan 2021 18:38:03 +0000
Message-ID: <109996.c763041619@nixpkgs.nixlore.dev>
In-Reply-To: <109996@nixpkgs.nixlore.dev>
References: <109996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109996#issuecomment-763041619
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We [were](https://nix-cache.s3.amazonaws.com/log/dghh3ygpkmd3v3hpyvypr0mrn82ghw4c-gperftools-2.8.drv) getting the warning even previously, but before it wasn't leading to this fatal problem.  Most likely that was triggered by the autoconf update &ndash; default, we still keep 269 and could switch to it selectively.
