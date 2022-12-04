From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.rapidfuzz: 2.13.2 -> 2.13.3 and fix darwin build
Date: Sun, 04 Dec 2022 00:02:08 +0000
Message-ID: <204153.c1336281854@nixpkgs.nixlore.dev>
In-Reply-To: <204153@nixpkgs.nixlore.dev>
References: <204153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204153#issuecomment-1336281854
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying again to see if the segmentation fault in the x86_64-darwin build is reproducible. It was not locally on a GitHub runner.

@ofborg build python310Packages.levenshtein
