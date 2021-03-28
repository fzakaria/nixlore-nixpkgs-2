From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3: 1.26.3 -> 1.26.4, python2Packages.urllib3: add patch for CVE-2021-28363
Date: Sun, 28 Mar 2021 15:47:44 +0000
Message-ID: <117891.c808914847@nixpkgs.nixlore.dev>
In-Reply-To: <117891@nixpkgs.nixlore.dev>
References: <117891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117891#issuecomment-808914847
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mweinelt thanks for the ping. The CVE listing states:
> The urllib3 library 1.26.x before 1.26.4

The version for `kodi.packages.urllib3` is `1.25.8+matrix.1` (so a patched version of `1.25`) which doesn't appear to be impacted by this :+1: Let me know if you have reason to believe otherwise.
