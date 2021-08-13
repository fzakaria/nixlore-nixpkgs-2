From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix flaky test and run tests as group
Date: Fri, 13 Aug 2021 12:43:50 +0000
Message-ID: <132087.c898432282@nixpkgs.nixlore.dev>
In-Reply-To: <132087@nixpkgs.nixlore.dev>
References: <132087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132087#issuecomment-898432282
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just rebased this, but the tests aren't going to work because kubernetes in general doesn't seem to work after the upgrade to 1.22 (#132759).  Investigating...
