From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda nixos test: fix hello world program
Date: Thu, 18 Mar 2021 11:43:01 +0000
Message-ID: <116677.c801853003@nixpkgs.nixlore.dev>
In-Reply-To: <116677@nixpkgs.nixlore.dev>
References: <116677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116677#issuecomment-801853003
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> P.S. are unicode characters allowed in nixpkgs?

Not sure. But no CI tests failed. You can still move the test script to a separate file with ending `*.agda` and open it from the test script. That should be absolutely failsafe.
