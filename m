From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Mon, 28 Aug 2023 22:32:51 +0000
Message-ID: <252045.c1696516721@nixpkgs.nixlore.dev>
In-Reply-To: <252045@nixpkgs.nixlore.dev>
References: <252045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252045#issuecomment-1696516721
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supposedly upstream fixed for file 5.45+ (see [issue](https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/346)), and that change is in the version currently in nixpkgs. Reverting file to 5.44 (only for the param to diffoscope itself, not globally) yields the same failure.
