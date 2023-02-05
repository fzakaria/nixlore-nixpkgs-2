From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Sun, 05 Feb 2023 19:55:16 +0000
Message-ID: <213619.c1418250137@nixpkgs.nixlore.dev>
In-Reply-To: <213619@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#issuecomment-1418250137
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I changed latte-dock to include plasma-workspace instead of kde-cli-tools.

This still doesn't fix the issue caused by using a _different version_ of `plasma-workspace` than the one actually running. Consider a non-NixOS user who is running plasma-workspace provided by their distribution. In that case we'd want to look at the version of _that_ plasma-workspace, as opposed to the version that's available in nixpkgs.
