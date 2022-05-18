From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools: add distutils patch to support cross-compilation
Date: Wed, 18 May 2022 15:42:47 +0000
Message-ID: <173435.c1130184558@nixpkgs.nixlore.dev>
In-Reply-To: <173435@nixpkgs.nixlore.dev>
References: <173435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173435#issuecomment-1130184558
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I bisected it and found that #169475 was responsible.
