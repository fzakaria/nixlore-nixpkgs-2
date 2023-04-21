From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.awk-language-server: init at 0.9.4
Date: Fri, 21 Apr 2023 05:04:55 +0000
Message-ID: <206058.c1517265123@nixpkgs.nixlore.dev>
In-Reply-To: <206058@nixpkgs.nixlore.dev>
References: <206058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206058#issuecomment-1517265123
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be better to use `buildNpmPackage` than to add it to `node-packages.json`.
