From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.3.4 -> 21.3.5
Date: Fri, 28 Jan 2022 08:37:21 +0000
Message-ID: <157068.c1023997182@nixpkgs.nixlore.dev>
In-Reply-To: <157068@nixpkgs.nixlore.dev>
References: <157068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157068#issuecomment-1023997182
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency check has always been failing in CI on *-darwin, apparently.  Example: https://github.com/NixOS/nixpkgs/pull/152678

To me it seems OK to merge, though `staging-next` is empty ATM so it might better be merged to `staging` _if_ it happens before the start of the next iteration.  (Or I'll just cancel the extra rebuilds triggered on Hydra.)
