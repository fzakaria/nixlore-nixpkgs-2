From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-unstable: 2020-06-23 -> 2020-07-28
Date: Mon, 03 Aug 2020 17:14:20 +0000
Message-ID: <93945.c668139247@nixpkgs.nixlore.dev>
In-Reply-To: <93945@nixpkgs.nixlore.dev>
References: <93945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93945#issuecomment-668139247
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this change the setup requirements for signing? I have a hydra running on 20.03 and I’m seeing failures when building on remote builders due to paths lacking signatures. See [example build](https://hydra.cons.org.nz/build/9182) and [hydra-queue-runner log](https://gist.github.com/thefloweringash/8aba7a69224c5f4ff7fc954425090941).

The bump includes a [change to how paths are copied](https://github.com/NixOS/hydra/commit/7622cbfe3706767a9e7635c1bd23c7f2a9eea4bf#diff-09d35108797d5e4cc3e05fb040546314L432-R478), which looks related.
