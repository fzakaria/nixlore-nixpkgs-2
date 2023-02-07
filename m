From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: apply patch to fix delay_span_bug ICE
Date: Tue, 07 Feb 2023 14:04:02 +0000
Message-ID: <214792.c1420827509@nixpkgs.nixlore.dev>
In-Reply-To: <214792@nixpkgs.nixlore.dev>
References: <214792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214792#issuecomment-1420827509
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/rust The upstream patch hasn't been approved. Assuming we have to land this today to get it in for this cycle (along with the scheduled OpenSSL update), we have two options:

1. Let `vector` (the only package, at least AFAIK, that's affected by this) regress for hopefully just one cycle, as people can always just pin it.
2. Revert the bump.

Thoughts?
