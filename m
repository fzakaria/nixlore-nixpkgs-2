From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: fix compilation on cross-compiled musl
Date: Sat, 14 Oct 2023 10:11:14 +0000
Message-ID: <260675.c1762785366@nixpkgs.nixlore.dev>
In-Reply-To: <260675@nixpkgs.nixlore.dev>
References: <260675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260675#issuecomment-1762785366
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had this with x86_64-unknown-linux-gnu -> aarch64-unknown-linux-musl earlier, so maybe the issue only occurs when cross-compiling to musl

After testing `pkgsCross.aarch64-multiplatform` and `pkgsCross.aarch64-multiplatform-musl`, I can confirm this appears to be triggered by cross-compiling to musl. I'll adjust the check accordingly.
