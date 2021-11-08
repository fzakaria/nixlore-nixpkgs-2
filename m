From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tqdm: allow disabling Pandas
Date: Mon, 08 Nov 2021 07:26:48 +0000
Message-ID: <144917.r799760128@nixpkgs.nixlore.dev>
In-Reply-To: <144917@nixpkgs.nixlore.dev>
References: <144917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144917#pullrequestreview-799760128
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As pointed out it is a test dependency only.

Also, we don't allow overrides of Python packages within the package set as you may end up with two different versions of the same package in the closure.
