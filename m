From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: 1.6.1 -> 1.7.0
Date: Tue, 12 Sep 2023 15:35:24 +0000
Message-ID: <247781.r1622553813@nixpkgs.nixlore.dev>
In-Reply-To: <247781@nixpkgs.nixlore.dev>
References: <247781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247781#pullrequestreview-1622553813
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this again on my PinePhone with the latest Nixpkgs and it works properly now.
The previous version 1.6.1 no longer works as it only takes black and white images like described in this issue: https://gitlab.com/postmarketOS/megapixels/-/issues/71. According to that issue, the [update of `libtiff` to 4.5.1](https://github.com/NixOS/nixpkgs/pull/239544) is what broke megapixels.

Reviewed-by: Luflosi <Luflosi@users.noreply.github.com>
