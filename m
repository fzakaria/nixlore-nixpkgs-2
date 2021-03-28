From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Sun, 28 Mar 2021 09:49:17 +0000
Message-ID: <116724.c808873036@nixpkgs.nixlore.dev>
In-Reply-To: <116724@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#issuecomment-808873036
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the problem is not the top-level .git but the one from the `3rdparty` submodule, which hasn't been stripped down: it's around 1.5GB. Deleting this would bring the size down to 2.2GB, which is still too much? Is the limit 2GB?
