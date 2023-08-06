From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv-mobile: init at 4.6.0-16; deepin: use opencv-mobile
Date: Sun, 06 Aug 2023 11:11:56 +0000
Message-ID: <247327.c1666818901@nixpkgs.nixlore.dev>
In-Reply-To: <247327@nixpkgs.nixlore.dev>
References: <247327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247327#issuecomment-1666818901
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, with my security hat on, the rate of updates we're likely to get from this worries me. opencv 4.6.0 itself is already vulnerable to:

https://nvd.nist.gov/vuln/detail/CVE-2023-2617
https://nvd.nist.gov/vuln/detail/CVE-2023-2618

So we'd have to mark this with `knownVulnerabilities` right off the bat.
