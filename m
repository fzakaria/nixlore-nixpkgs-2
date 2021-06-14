From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-ls: drop test that fail on aarch64 for aarch64 builds
Date: Mon, 14 Jun 2021 08:32:20 +0000
Message-ID: <126747.c860498457@nixpkgs.nixlore.dev>
In-Reply-To: <126747@nixpkgs.nixlore.dev>
References: <126747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126747#issuecomment-860498457
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I quite like it running at least some of the tests. If each update introduces more and more failures then maybe we can swap to not test on aarch64 just to make life easier.

I might also play with getting the aarch64 tests to run in a qemu environment so they can run the tests in GH actions in the terraform-ls repo and hopefully resolve some of these issues upstream
