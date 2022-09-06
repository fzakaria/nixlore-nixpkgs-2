From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.1.1 -> 5.2.0
Date: Tue, 06 Sep 2022 19:01:23 +0000
Message-ID: <189916.r1098108265@nixpkgs.nixlore.dev>
In-Reply-To: <189916@nixpkgs.nixlore.dev>
References: <189916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189916#pullrequestreview-1098108265
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`gawk-5.2.0` can't build `linux_latest` as is due to a memory corruption regression: https://lwn.net/Articles/907281/
