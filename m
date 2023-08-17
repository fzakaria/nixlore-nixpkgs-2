From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.34.3 > 1.37.0
Date: Thu, 17 Aug 2023 13:32:13 +0000
Message-ID: <246551.c1682294373@nixpkgs.nixlore.dev>
In-Reply-To: <246551@nixpkgs.nixlore.dev>
References: <246551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246551#issuecomment-1682294373
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the passthru driver is bad, in one of our projects we need to override the playwright-test version but it doesnt impact the driver version (or vice-versa, dont remember). I've made this hackish change to avoid the silent mismatch but didn't have time to clean it up https://github.com/NixOS/nixpkgs/pull/249738
