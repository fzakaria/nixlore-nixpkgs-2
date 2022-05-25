From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.15.2 -> 0.15.3-3
Date: Wed, 25 May 2022 15:33:27 +0000
Message-ID: <174485.c1137445216@nixpkgs.nixlore.dev>
In-Reply-To: <174485@nixpkgs.nixlore.dev>
References: <174485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174485#issuecomment-1137445216
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think the problem is with the update script here in Nixpkgs; [this line](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/development/compilers/purescript/purescript/update.sh#L17) doesn't take prereleases into account.
