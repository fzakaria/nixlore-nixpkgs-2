From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.markdown2: 2.4.1 -> 2.4.3, address XSS issue SNYK-PYTHON-MARKDOWN2-2606985
Date: Mon, 05 Sep 2022 23:50:27 +0000
Message-ID: <188803.c1237530783@nixpkgs.nixlore.dev>
In-Reply-To: <188803@nixpkgs.nixlore.dev>
References: <188803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188803#issuecomment-1237530783
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think we should backport this bump-and-all as there's a ReDoS fix in there somewhere and also enabling the tests reveals that our 22.05-shipped `markdown2` doesn't work with 22.05's `pygments` - also fixed in 2.4.3.
