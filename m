From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] ghostscript: add patch for CVE-2023-38559
Date: Mon, 18 Sep 2023 19:47:38 +0000
Message-ID: <254253.c1724268189@nixpkgs.nixlore.dev>
In-Reply-To: <254253@nixpkgs.nixlore.dev>
References: <254253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254253#issuecomment-1724268189
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thoughts, I'm going to backport the bump instead. Looking at the commits between 10.01.2 and 10.02.0, there are numerous fixes for buffer overruns, segfaults, "crashes".. not captured in CVEs.
