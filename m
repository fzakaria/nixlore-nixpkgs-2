From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.3 -> 0.4
Date: Fri, 11 Sep 2020 08:01:55 +0000
Message-ID: <97711.c690941633@nixpkgs.nixlore.dev>
In-Reply-To: <97711@nixpkgs.nixlore.dev>
References: <97711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97711#issuecomment-690941633
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked that `nix-build -A openrgb --check` fails without the fix, and passes with the fix so the patch seems to be necessary and sufficient.
Upstream pull request opened at https://gitlab.com/CalcProgrammer1/OpenRGB/-/merge_requests/152
