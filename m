From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2022.3.8.2 -> 2022.4.8
Date: Sun, 17 Apr 2022 00:34:37 +0000
Message-ID: <167845.c1100777699@nixpkgs.nixlore.dev>
In-Reply-To: <167845@nixpkgs.nixlore.dev>
References: <167845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167845#issuecomment-1100777699
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This went forward as https://github.com/NixOS/nixpkgs/pull/168979 .  (Oops, I didn't look for duplicates before I created that PR.)

About certifi: Without it, the build fails with this error message:
```
ERROR: Could not find a version that satisfies the requirement certifi (from yt-dlp) (from versions: none)
ERROR: No matching distribution found for certifi
```
