From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingw: Disalbe FORTIFY_SOURCE by default.
Date: Wed, 11 Aug 2021 12:18:30 +0000
Message-ID: <133479.c896778126@nixpkgs.nixlore.dev>
In-Reply-To: <133479@nixpkgs.nixlore.dev>
References: <133479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133479#issuecomment-896778126
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 We'd have to add it to all links with fortify enabled, but just adding -lssp when fortify is given results in failed autoconf checks. Would need to track down the proper fix.
