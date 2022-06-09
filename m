From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: disable another test on aarch64-linux
Date: Thu, 09 Jun 2022 06:47:48 +0000
Message-ID: <176991.c1150736907@nixpkgs.nixlore.dev>
In-Reply-To: <176991@nixpkgs.nixlore.dev>
References: <176991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176991#issuecomment-1150736907
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well great... again it showed only one failing test and when we disabled it, another started failing with the same error instead.  `tests/test_blackd.py::BlackDTestCase::test_cors_preflight`
