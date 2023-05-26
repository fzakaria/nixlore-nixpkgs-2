From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: fix CVE-2023-29383
Date: Fri, 26 May 2023 11:54:29 +0000
Message-ID: <233924.c1564277308@nixpkgs.nixlore.dev>
In-Reply-To: <233924@nixpkgs.nixlore.dev>
References: <233924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233924#issuecomment-1564277308
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _Needs analysis as to why OfBorg / shadow, shadow.passthru.tests on aarch64-linux fails with the changes from this PR_

It turns out the proper fix needs both https://github.com/shadow-maint/shadow/pull/687/commits/a0794b37105b616afa68347271c3e5e1bf4215f3 and  https://github.com/shadow-maint/shadow/commit/2eaea70111f65b16d55998386e4ceb4273c19eb4.

Pushed another attempt at: https://github.com/NixOS/nixpkgs/commit/6205c728a627dfba083450bc6eac2d48e0d36509.
