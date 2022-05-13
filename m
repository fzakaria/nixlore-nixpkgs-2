From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Fri, 13 May 2022 14:35:16 +0000
Message-ID: <172820.c1126127853@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1126127853
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reducing the dictionary size does actually seem to make both compression and decompression faster, so I'll make that change.

I don't particularly feel like iterating on this to find the perfect value though, so I'll suggest that as a follow-up activity to anybody who's interested.
