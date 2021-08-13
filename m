From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 13 Aug 2021 01:54:09 +0000
Message-ID: <131928.c898099525@nixpkgs.nixlore.dev>
In-Reply-To: <131928@nixpkgs.nixlore.dev>
References: <131928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131928#issuecomment-898099525
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: libffi/tracker timeouts, I bisected libffi src to https://github.com/libffi/libffi/commit/9ba559217bea0803263a9a9a0bafcf9203606f5b and didn't see an obvious fix. Might be best to revert for now and follow up separately
