From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5..10}: add RTTI
Date: Fri, 24 Jul 2020 07:55:15 +0000
Message-ID: <91682.c663395731@nixpkgs.nixlore.dev>
In-Reply-To: <91682@nixpkgs.nixlore.dev>
References: <91682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91682#issuecomment-663395731
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer could you please take a look?
While I only build some packages, this shouldn't be able to break anything using clang as compiler, because it just makes sure RTTI is enabled for llvm and clang (instead of only clang).
