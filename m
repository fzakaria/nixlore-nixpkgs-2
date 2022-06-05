From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi's urllib3 might be vulnerable to CVE-2021-33503
Date: Sun, 05 Jun 2022 00:32:52 +0000
Message-ID: <176270.c1146712419@nixpkgs.nixlore.dev>
In-Reply-To: <176270@nixpkgs.nixlore.dev>
References: <176270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176270#issuecomment-1146712419
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [here](https://github.com/xbmc/repo-scripts/tree/matrix/script.module.urllib3). It seems like `kodi` developers pull upstream code right into their tree and then make a few minor additions for packaging as seen [here](https://github.com/xbmc/repo-scripts/pull/1988).
