From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numpy: 1.19.4 -> 1.20.1
Date: Tue, 02 Feb 2021 18:24:09 +0000
Message-ID: <111671.c771865603@nixpkgs.nixlore.dev>
In-Reply-To: <111671@nixpkgs.nixlore.dev>
References: <111671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111671#issuecomment-771865603
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably best not to break scikit-learn, since that package has a lot of reverse dependencies.

Therefore, I think either I should disable the failing scikit-learn test, or we should wait to merge this PR until a patch is available from scikit-learn upstream, whichever ya'll think is best.
