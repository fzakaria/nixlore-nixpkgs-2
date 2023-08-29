From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.scikit-bio: 0.5.8 -> 0.5.9
Date: Tue, 29 Aug 2023 03:39:51 +0000
Message-ID: <252059.c1696719842@nixpkgs.nixlore.dev>
In-Reply-To: <252059@nixpkgs.nixlore.dev>
References: <252059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252059#issuecomment-1696719842
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs human intervention:

1. https://github.com/biocore/scikit-bio/pull/1867 caps scipy at <= 1.10.1. We are already on 1.11.2.
2. https://github.com/biocore/scikit-bio/pull/1863 replaces cachecontrol and lockfile dependencies with requests.
