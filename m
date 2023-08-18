From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sabnbzd: 3.7.2 -> 4.0.3
Date: Fri, 18 Aug 2023 21:36:09 +0000
Message-ID: <248411.c1684458793@nixpkgs.nixlore.dev>
In-Reply-To: <248411@nixpkgs.nixlore.dev>
References: <248411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248411#issuecomment-1684458793
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bump addressed https://nvd.nist.gov/vuln/detail/CVE-2023-34237, but I'm unsure what to do about 23.05.

I *would* look at patching, but the fix itself introduces a behaviour change (changes calling convention of a script?) that might be confusing if it crept into the stable version without notification. Bumping to 4.x is obviously a more severe change, but at least it would raise the attention of users.
