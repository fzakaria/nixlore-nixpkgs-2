From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: revert withdrawn releases
Date: Thu, 13 Oct 2022 16:28:04 +0000
Message-ID: <195828.c1277881996@nixpkgs.nixlore.dev>
In-Reply-To: <195828@nixpkgs.nixlore.dev>
References: <195828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195828#issuecomment-1277881996
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [openssl.org/source/openssl-3.0.6.tar.gz](https://www.openssl.org/source/openssl-3.0.6.tar.gz) is 404ing now, hopefully this doesn't take too long to get to master from staging.

The releases were withdrawn, hence the revert.

> Since it's a revert is it safe to bring it to master immediately without worrying about mass rebuilds?

They're both mass rebuilds, so they have to go through staging. Also the releases were not really security relevant.
