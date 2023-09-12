From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Tue, 12 Sep 2023 12:25:14 +0000
Message-ID: <252348.c1715625810@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1715625810
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Between the last test I did and the current commit is a few commits on bcachefs and a rebase on newest master.
Interesting, `bcachefsSimple` is giving me the same error now as `bcachefsEncrypted`, when it did not do this before, and still works on my hardware... However, `bcachefsMulti` still works.
The kernel error seems to be strangely repeatable, but also very random... A race condition somewhere?
