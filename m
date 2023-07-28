From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Fri, 28 Jul 2023 22:40:37 +0000
Message-ID: <218441.c1656406200@nixpkgs.nixlore.dev>
In-Reply-To: <218441@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#issuecomment-1656406200
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test currently non-deterministically fails, I think due to https://gitlab.com/cherrypicker/unl0kr/-/issues/36 .

https://gitlab.com/cherrypicker/unl0kr/-/issues/36 is now fixed, and after updating this test to use unl0kr 2.0.0, this test now passes. I'll tidy up this PR.
