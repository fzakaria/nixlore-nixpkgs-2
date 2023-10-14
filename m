From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.numba: enable
Date: Sat, 14 Oct 2023 02:13:04 +0000
Message-ID: <260478.c1762502691@nixpkgs.nixlore.dev>
In-Reply-To: <260478@nixpkgs.nixlore.dev>
References: <260478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260478#issuecomment-1762502691
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need #256140 to update `awkward` since it doesn't want to build against the new numba.
