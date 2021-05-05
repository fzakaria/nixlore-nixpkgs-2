From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build jellyfin from source, jellyfin: 10.7.2 -> 10.7.5
Date: Wed, 05 May 2021 07:41:26 +0000
Message-ID: <120344.c832482247@nixpkgs.nixlore.dev>
In-Reply-To: <120344@nixpkgs.nixlore.dev>
References: <120344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344#issuecomment-832482247
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That'll pick up the updated package as expected - no further changes needed.

I'm using flakes and added my branch as another input until it's merged and I did set the equivalent `services.jellyfin.package = MY_INPUT.jellyfin;`
