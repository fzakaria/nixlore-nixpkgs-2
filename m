From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansifilter: fix non-determinism in gzipped manpages with s/gzip/gzip -n/
Date: Sat, 06 Nov 2021 19:29:40 +0000
Message-ID: <144913.r799470484@nixpkgs.nixlore.dev>
In-Reply-To: <144913@nixpkgs.nixlore.dev>
References: <144913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144913#pullrequestreview-799470484
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Wasn't familiar with this but `grep -r 'gzip.*-n'` reveals this is a well-established method in nixpkgs. For example, 96167307bd3a87889050d61bf31e0170db2c75c0

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
