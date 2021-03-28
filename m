From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3: 1.26.3 -> 1.26.4, python2Packages.urllib3: add patch for CVE-2021-28363
Date: Sun, 28 Mar 2021 17:26:16 +0000
Message-ID: <117891.c808928280@nixpkgs.nixlore.dev>
In-Reply-To: <117891@nixpkgs.nixlore.dev>
References: <117891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117891#issuecomment-808928280
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - it includes a test ~which passes when tests are temporarily enabled~ wait, no, it is skipped for py2 - I will try to think if there's anything I can do about it...

Digging into it a bit, I actually have a feeling that the vulnerable feature isn't supported in py2, so this may just not be vulnerable. Not confident enough to just skip patching though.
