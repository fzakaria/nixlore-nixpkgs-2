From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_78 fails to build on staging
Date: Mon, 23 Nov 2020 15:29:26 +0000
Message-ID: <104483.c732233582@nixpkgs.nixlore.dev>
In-Reply-To: <104483@nixpkgs.nixlore.dev>
References: <104483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104483#issuecomment-732233582
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverted the revert and modified it in 6100bc29f72b85332014bb4362721eda379e0e03
spidermonkey_78 builds, cross-compiling numpy and cffi still works, and `python3.tests` also succeeds.
