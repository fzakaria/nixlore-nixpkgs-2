From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: 0.7 -> 0.8
Date: Thu, 15 Dec 2022 14:00:35 +0000
Message-ID: <204820.c1353136748@nixpkgs.nixlore.dev>
In-Reply-To: <204820@nixpkgs.nixlore.dev>
References: <204820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204820#issuecomment-1353136748
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you confirm that the commit ID exists in this file?

I checked, and there is no commit.
I could fix this with `leaveDotGit = true;` and by adding `git` to `nativeBuildInputs`. Or is there a better solution? (Replacing the git commands in `OpenRGB.pro` would be harder to maintain.)
