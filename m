From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrow-cpp: 9.0.1 -> 11.0.0
Date: Fri, 03 Feb 2023 08:30:52 +0000
Message-ID: <213324.c1415342450@nixpkgs.nixlore.dev>
In-Reply-To: <213324@nixpkgs.nixlore.dev>
References: <213324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213324#issuecomment-1415342450
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Would you please test if the standard workaround of using `gcc12Stdenv` and passing `-lgcc` to `NIX_LDFLAGS` on aarch64-linux works?
