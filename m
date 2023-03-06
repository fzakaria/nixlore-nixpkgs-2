From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spamassassin: add smoke-test
Date: Mon, 06 Mar 2023 07:51:03 +0000
Message-ID: <215464.c1455633403@nixpkgs.nixlore.dev>
In-Reply-To: <215464@nixpkgs.nixlore.dev>
References: <215464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215464#issuecomment-1455633403
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No but they should and the next person updating or touching spamassassin will notice that ofborg fails and will be confused. 

Hmm, strictly speaking, the test is working and does indicate the state of the package, since Spamassassin is currently broken in nixpkgs. But it’s fine by me if we get it fixed first.

> Please fix the test first and then I'll happily merge it.

The test itself is working, only Spamassassin is currently broken as per #215463. I’ll try and take another look at that issue, although I’m not big on C and its tooling, unfortunately. Alternatively, we might want to mark Spamassassin as broken.
