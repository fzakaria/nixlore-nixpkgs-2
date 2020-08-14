From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Fri, 14 Aug 2020 12:04:06 +0000
Message-ID: <89793.c674041832@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-674041832
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also, it might be easier to do the gcc bump or the binutils bump, but both complicates regressions significantly

Bumping gcc before might actually break more things than updating both at the same time. The best option would be to create a hydra job for the combined update as @lovesegfault suggested. If it breaks badly the next try would be to bump binutils only.
