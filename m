From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: use the short form argument to base64 for busybox compatibility.
Date: Fri, 07 Jul 2023 08:47:42 +0000
Message-ID: <241949.c1625072896@nixpkgs.nixlore.dev>
In-Reply-To: <241949@nixpkgs.nixlore.dev>
References: <241949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241949#issuecomment-1625072896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that this wouldn't be a busybox test, what would you call it then?

Of course busybox is involved, but what we're testing now is that the test driver deals with it correctly.
We could have two tests
 - `nixosTests.nixos-test-driver.busybox`: quick test for checking that the nixos test driver works when the image uses busybox
 - `nixosTests.busybox`: other tests for busybox in relation to NixOS
