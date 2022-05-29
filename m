From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pikepdf: fix build on aarch64-darwin
Date: Sun, 29 May 2022 00:59:46 +0000
Message-ID: <175207.c1140352065@nixpkgs.nixlore.dev>
In-Reply-To: <175207@nixpkgs.nixlore.dev>
References: <175207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175207#issuecomment-1140352065
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it’s the best approach, but the latest change fixes the ocrmypdf build failure with sandboxing enabled on Darwin.

`os.nice()` is definitely optional. I opened a PR upstream: https://github.com/ocrmypdf/OCRmyPDF/pull/973
I'll change it to use `fetchpatch`, wait for ofborg, and then merge.
