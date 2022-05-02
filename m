From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.preprocess-cancellation: fix build
Date: Mon, 02 May 2022 06:33:54 +0000
Message-ID: <171200.c1114541529@nixpkgs.nixlore.dev>
In-Reply-To: <171200@nixpkgs.nixlore.dev>
References: <171200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171200#issuecomment-1114541529
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, the version information is missing: `result/lib/python3.9/site-packages/preprocess_cancellation-0.0.0.dist-info`.

That's what I meant when I said that PEP 621 metadata needs to be added in #171190. To have a fully "correct" build with setuptools, you also need to add the dependencies to pyproject.toml.
