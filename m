From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2020.3 -> 2021.8.0
Date: Fri, 10 Feb 2023 14:32:08 +0000
Message-ID: <214762.c1425890832@nixpkgs.nixlore.dev>
In-Reply-To: <214762@nixpkgs.nixlore.dev>
References: <214762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214762#issuecomment-1425890832
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a PR #215689 (based on this PR) that splits TBB into versioned packages in order to minimize breakage while still allowing to use TBB 2021.8 as a dependency (some packages require this).
