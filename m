From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitMinimal: build without gettext
Date: Tue, 08 Dec 2026 11:23:33 +0000
Message-ID: <598661.r6239440073@nixpkgs.nixlore.dev>
In-Reply-To: <598661@nixpkgs.nixlore.dev>
References: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661#pullrequestreview-6239440073
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208112333.hRTCmewEEQrFIZVL2R-DqeRqFFPHb0bulht5cbH_xiI@z>

Approved.

Looks good! Works fine on my side too (minus musl failing tests on some of its deps, as it often happens).
One thing I actually realised just now; despite changes to`withGettext`, `gettext` itself should have also not been included in build-time deps unconditionally. Probably something for the next major git release? Not sure if we want to make another PR to target git right now, since it's a build-time only issue, with `gettext` not persisting beyond that.

Reviewed-by: dmkhitaryan <dmkhitaryan@users.noreply.github.com>
