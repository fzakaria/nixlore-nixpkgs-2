From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels 2021-08-18
Date: Sun, 22 Aug 2021 08:42:19 +0000
Message-ID: <134692.c903234643@nixpkgs.nixlore.dev>
In-Reply-To: <134692@nixpkgs.nixlore.dev>
References: <134692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134692#issuecomment-903234643
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the kernels should be marked with `meta.broken` or some similar eval failure (for the periods when they are broken).  It would be a bit less messy on Hydra and perhaps also for consumers of those kernels.
