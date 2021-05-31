From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: 5.6.0 -> 6.0.0.1
Date: Mon, 31 May 2021 21:19:33 +0000
Message-ID: <124223.c851686907@nixpkgs.nixlore.dev>
In-Reply-To: <124223@nixpkgs.nixlore.dev>
References: <124223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124223#issuecomment-851686907
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the breakage is minimal do we still need both versions? Maybe we can drop 5.7.0.

With nothing else depending on it in Nixpkgs, perhaps it's the right call. I doubt many people besides me are using this from Nix. I've removed the 5.7 version.
