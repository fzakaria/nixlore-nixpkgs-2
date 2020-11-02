From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: 1.9.2 -> 1.9.4
Date: Mon, 02 Nov 2020 15:14:51 +0000
Message-ID: <102379.c720533247@nixpkgs.nixlore.dev>
In-Reply-To: <102379@nixpkgs.nixlore.dev>
References: <102379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102379#issuecomment-720533247
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. I went ahead and replaced the backtick expansion (can't actually quote it here because I can't get escaping the backticks to work right) by `$PWD` which is even cleaner than `$(pwd)` (IMO) and implemented the closure reduction options suggested.
