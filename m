From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.8.4 -> 1.8.9
Date: Mon, 09 May 2022 21:17:54 +0000
Message-ID: <171698.c1121591401@nixpkgs.nixlore.dev>
In-Reply-To: <171698@nixpkgs.nixlore.dev>
References: <171698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171698#issuecomment-1121591401
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my current understanding is that this cannot work with hydra as it stands at all, since fetching a cargo.lock and deducing inputs from it is ifd, so it's actually nice of ofborg to fail the way it does.  welp.
