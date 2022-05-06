From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {citra,duckstation}: Cubeb audio backend doesn't work on SDL interface
Date: Fri, 06 May 2022 20:58:07 +0000
Message-ID: <171173.c1120003017@nixpkgs.nixlore.dev>
In-Reply-To: <171173@nixpkgs.nixlore.dev>
References: <171173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171173#issuecomment-1120003017
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I should have clarified. libcubeb uses `dlopen()`, you need libpulse, sndio, jack and friends in `LD_LIBRARY_PATH`.
