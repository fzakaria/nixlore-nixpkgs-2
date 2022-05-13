From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_91: 91.8.0 -> 91.9.0
Date: Fri, 13 May 2022 16:18:16 +0000
Message-ID: <172351.c1126228972@nixpkgs.nixlore.dev>
In-Reply-To: <172351@nixpkgs.nixlore.dev>
References: <172351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172351#issuecomment-1126228972
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unfortunately every monthly releases security disclosure includes a mostly opaque last entry, i.e. https://www.mozilla.org/en-US/security/advisories/mfsa2022-17/#CVE-2022-29917 which may or may not apply to spidermonkey. I wasn't sure if it makes sense to target staging on something tagged security, though this isn't really a not previously disclosed issue or anything.
