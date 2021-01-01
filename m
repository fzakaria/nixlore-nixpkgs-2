From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt512: fix darwin patches
Date: Fri, 01 Jan 2021 12:17:08 +0000
Message-ID: <108115.r560584827@nixpkgs.nixlore.dev>
In-Reply-To: <108115@nixpkgs.nixlore.dev>
References: <108115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108115#pullrequestreview-560584827
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirmed the patches do not apply on master when run on darwin (i.e. we need this PR to fix the build failure on master).
I confirmed the patches do apply in a61f20e when run on darwin and qt512 starts to build on darwin.
I have not tested the full build on darwin.

Reviewed-by: prusnak <prusnak@users.noreply.github.com>
