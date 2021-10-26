From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 107: eclair-0.6.1: 1 advisory [9.4]
Date: Tue, 26 Oct 2021 23:22:48 +0000
Message-ID: <142960.c952404381@nixpkgs.nixlore.dev>
In-Reply-To: <142960@nixpkgs.nixlore.dev>
References: <142960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142960#issuecomment-952404381
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ACINQ Eclair before 0.6.3 allows loss of funds because of dust HTLC exposure.

The CVE is incorrect here - 0.6.3 does not exist, the fix is in 0.6.2 (which does).
