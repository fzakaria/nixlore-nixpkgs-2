From: "tomgray" <tomgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: moved to linux-kernels.nix
Date: Thu, 14 Dec 2023 19:24:31 +0000
Message-ID: <232136.c1856449018@nixpkgs.nixlore.dev>
In-Reply-To: <232136@nixpkgs.nixlore.dev>
References: <232136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232136#issuecomment-1856449018
X-GitHub-Login: tomgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for making this fix.

Kernels >= 6.4 need a later version of upstream that includes https://github.com/google/gasket-driver/pull/13.

I worked around this on `nixos-23.11` with this: https://github.com/NixOS/nixpkgs/issues/244009#issuecomment-1838033732
