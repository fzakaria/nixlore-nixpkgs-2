From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 0ad: fix build by using gcc9Stdenv
Date: Wed, 20 Jan 2021 16:43:27 +0000
Message-ID: <108761.c763775122@nixpkgs.nixlore.dev>
In-Reply-To: <108761@nixpkgs.nixlore.dev>
References: <108761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108761#issuecomment-763775122
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 9bb3fcc broke the build by not replacing one pkgconfig that should have been replaced. I added a commit that fixes this.
