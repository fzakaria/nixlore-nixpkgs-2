From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: Avoid including both the wrapped and unwrapped versions.
Date: Sun, 06 Jun 2021 08:14:24 +0000
Message-ID: <125669.r676839486@nixpkgs.nixlore.dev>
In-Reply-To: <125669@nixpkgs.nixlore.dev>
References: <125669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125669#pullrequestreview-676839486
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, this creates `share/man/man`... so it would seem better to simply remove this piece of code.
