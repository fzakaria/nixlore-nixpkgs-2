From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.azure-*: update
Date: Sun, 05 Feb 2023 12:06:43 +0000
Message-ID: <211553.c1417637410@nixpkgs.nixlore.dev>
In-Reply-To: <211553@nixpkgs.nixlore.dev>
References: <211553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211553#issuecomment-1417637410
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures are unrelated to this pr.
- dvc
  dependency failure on dvc-data
- dvc-with-remotes
  dependency failure on dvc-data
- python310Packages.dalle-mini
  dependency failure on flax
- python310Packages.gensim
  missing dependeny FuzzyTM
- python311Packages.gensim
  longintrepr.h: No such file or directory
- python311Packages.parsedmarc
  dependency failure on fastapi
