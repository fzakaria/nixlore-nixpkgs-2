From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somafm-cli: init at 0.3.1
Date: Sat, 29 Aug 2020 09:50:52 +0000
Message-ID: <96388.r478114889@nixpkgs.nixlore.dev>
In-Reply-To: <96388@nixpkgs.nixlore.dev>
References: <96388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96388#pullrequestreview-478114889
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! 

`make install` doesn't work on Darwin, and the Makefile seems redundant too since it's essentially a single shell script.

I suggest installing `src/somafm` directly into `$out/bin/somafm`.

Also can you make this PR one commit?
