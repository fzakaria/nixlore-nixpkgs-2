From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: implement fetchxrd and add test-xrdcp
Date: Mon, 27 Mar 2023 13:30:07 +0000
Message-ID: <222252.c1485095422@nixpkgs.nixlore.dev>
In-Reply-To: <222252@nixpkgs.nixlore.dev>
References: <222252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222252#issuecomment-1485095422
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Do you have time taking a look at this PR?

It should automate the test of execution for xrootd (specifically xrdcp), making it easier to merge automatical updates made by r-ryantm.

BTW, should we add `root` into `xrootd.passthru.tests`?
