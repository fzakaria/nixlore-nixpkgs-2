From: "skyfmmf" <skyfmmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.5 -> 2.3.0
Date: Tue, 04 Jul 2023 21:56:25 +0000
Message-ID: <205220.c1620783053@nixpkgs.nixlore.dev>
In-Reply-To: <205220@nixpkgs.nixlore.dev>
References: <205220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205220#issuecomment-1620783053
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag I fixed the darwin tests. Apparently they need sysctl (to get the number of cores) and iconv to pass.
