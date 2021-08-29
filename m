From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: disable NEON on armv7l
Date: Sun, 29 Aug 2021 08:03:01 +0000
Message-ID: <136079.c907748384@nixpkgs.nixlore.dev>
In-Reply-To: <136079@nixpkgs.nixlore.dev>
References: <136079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136079#issuecomment-907748384
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling NEON for lowest-common-denominator aarch32 platforms seems reasonable.

It looks like XU4 has a Cortex A15 which should have NEON support though, no?
