From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Fri, 19 Nov 2021 20:08:55 +0000
Message-ID: <145824.c974399388@nixpkgs.nixlore.dev>
In-Reply-To: <145824@nixpkgs.nixlore.dev>
References: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824#issuecomment-974399388
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak @lovesegfault I created a NixOS test which proves that the upgrade to libmtp 1.1.19 is **not** the cause of the regression. https://github.com/NixOS/nixpkgs/pull/146084, if someone uses `nix-bisect` with my test, we can find the cause of the regression.
