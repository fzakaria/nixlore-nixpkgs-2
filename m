From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: apply patch for CVE-2023-4807
Date: Fri, 08 Sep 2023 22:33:39 +0000
Message-ID: <254106.c1712300856@nixpkgs.nixlore.dev>
In-Reply-To: <254106@nixpkgs.nixlore.dev>
References: <254106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254106#issuecomment-1712300856
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to the low severity of this issue we are not issuing new releases of
> OpenSSL at this time. The fix will be included in the next releases when they
> become available. The fix is also available in commit 4bfac447 (for 3.1),
> commit 6754de4a (for 3.0), and commit a632d534 (for 1.1.1) in the OpenSSL git
> repository.

We will also need changes to `openssl_3_0`, but we can also wait for the release on monday. No strong opinion tbh.
