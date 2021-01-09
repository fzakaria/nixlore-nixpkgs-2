From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZTS: ZFS Test Suite
Date: Sat, 09 Jan 2021 10:48:38 +0000
Message-ID: <108649.c757131217@nixpkgs.nixlore.dev>
In-Reply-To: <108649@nixpkgs.nixlore.dev>
References: <108649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108649#issuecomment-757131217
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got it (mostly?) running now, see https://github.com/Mindavi/nixpkgs/tree/feature/zfs-tests.

However, the test suite takes very long to run (I've not yet ran it to completion because it takes so long). Would you have any pointers on what tests are more critical than others? I don't think we can let hydra run tests that take more than an hour (and I don't want to take up all resources just for the zfs support).

The test suite supports selecting parts by using `run` files or by using `tags` (such as `-T zdb`). I think it's best to select the most critical ones and leave the others off by default, otherwise I think it'll be too much of a burden on the infrastructure.

I'll let the test suite run for today. I'll post a log here and if I find any issues I might notify upstream or the NixOS ZFS maintainers.

Thanks for the suggestion, this is interesting to look at :).
