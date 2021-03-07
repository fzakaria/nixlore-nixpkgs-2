From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Sun, 07 Mar 2021 02:45:48 +0000
Message-ID: <114881.c792179441@nixpkgs.nixlore.dev>
In-Reply-To: <114881@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#issuecomment-792179441
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@omasanori Even though this does not update cypari2 or pari, I am marking this as ready for review. I will submit a PR to update cypari2 on staging as soon as this PR is merged, but will probably wait a little bit more for the pari upgrade. 

Note that I've included an upstream patch to fix numpy usage which currently breaks sage tests. If you don't have enough time to review the whole thing I can split the numpy fix off into a separate PR. I won't wait for ofborg's test run, but if it's green this should be ready to merge.
