From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitkraken no shared packages
Date: Mon, 29 May 2023 19:39:57 +0000
Message-ID: <186250.c1567458139@nixpkgs.nixlore.dev>
In-Reply-To: <186250@nixpkgs.nixlore.dev>
References: <186250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186250#issuecomment-1567458139
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you still see this?

gitkraken has been updated several times since you opened this report, though the `/usr/share/gitkraken/gitkraken` makes me think this might not have been running nix's gitkraken in the first place (I'd expect something like `/nix/store/*-gitkraken-<version>/share/gitkraken/gitkraken` if the error is using an absolute path).
