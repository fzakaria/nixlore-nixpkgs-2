From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitx-bin: init at 0.23
Date: Mon, 17 Apr 2023 06:09:11 +0000
Message-ID: <225130.c1510761141@nixpkgs.nixlore.dev>
In-Reply-To: <225130@nixpkgs.nixlore.dev>
References: <225130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225130#issuecomment-1510761141
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unfamiliar with building with Xcode, but you might want to use `xcodebuild`.
If it is difficult, you can add it as `gitx-bin`.
Also, `gitx` seems to be a darwin-specific application and should be added to `pkgs/os-specific/darwin`.
