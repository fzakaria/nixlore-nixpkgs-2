From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jellyfin-web` 10.8.10 is unable to be used on Chrome versions lower than 80
Date: Mon, 08 May 2023 14:16:17 +0000
Message-ID: <229899.c1538437983@nixpkgs.nixlore.dev>
In-Reply-To: <229899@nixpkgs.nixlore.dev>
References: <229899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229899#issuecomment-1538437983
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this was filed, the NodeJS version got bumped in #230474, removing some special-casing for Jellyfin. There's a chance that might have fixed this issue, will take a look once the builds are cached.
