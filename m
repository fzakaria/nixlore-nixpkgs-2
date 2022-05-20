From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awless: avoid building on aarch64-linux
Date: Fri, 20 May 2022 18:45:27 +0000
Message-ID: <173792.c1133208170@nixpkgs.nixlore.dev>
In-Reply-To: <173792@nixpkgs.nixlore.dev>
References: <173792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173792#issuecomment-1133208170
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could probably patch its go.mod and go.sum

It's so old it's using still using dep so there is no go.mod or go.sum

I really think unless you or someone else takes up maintainership of awless this should be dropped.
