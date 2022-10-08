From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-design-icons: 6.6.96 -> 7.0.96
Date: Sat, 08 Oct 2022 14:05:21 +0000
Message-ID: <195031.c1272327991@nixpkgs.nixlore.dev>
In-Reply-To: <195031@nixpkgs.nixlore.dev>
References: <195031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195031#issuecomment-1272327991
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package was broken by #173430, along with many other font packages (see #193478). I've fixed the build for now by following #175381 as an example, but I'm not sure if its approach will be good for the long-term. Seems like a much bigger issue that needs to be addressed, what with the large number of font packages that are broken.
