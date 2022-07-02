From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixopsUnstable fails to build on nixos-unstable (66e8dceabcd)
Date: Sat, 02 Jul 2022 14:50:54 +0000
Message-ID: <179223.c1172910886@nixpkgs.nixlore.dev>
In-Reply-To: <179223@nixpkgs.nixlore.dev>
References: <179223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179223#issuecomment-1172910886
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is already a PR to address this at #178811

And fwiw I had to bisect this to fix my config, first bad commit is 11ea0e99b713744b5e76141fb26a3d4b4d16c507
