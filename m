From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pzip: init at 0.2.0
Date: Wed, 27 Sep 2023 09:26:35 +0000
Message-ID: <257498.r1646019094@nixpkgs.nixlore.dev>
In-Reply-To: <257498@nixpkgs.nixlore.dev>
References: <257498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257498#pullrequestreview-1646019094
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your PR. I have successfully build the pzip package and tested the binaries.

However, maybe you want to use the more generic `buildGoModule` and overwrite it with `buildGo121Module` as I wrote in the review comments.
