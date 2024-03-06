From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updater script for `xorg.*` packages
Date: Wed, 06 Mar 2024 08:46:03 +0000
Message-ID: <207978.c1980359119@nixpkgs.nixlore.dev>
In-Reply-To: <207978@nixpkgs.nixlore.dev>
References: <207978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1980359119
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a simplified script (based on @NickCao's) to update all xorg packages together at #293704.

It uses the perl script which regenerates all expressions even if only 1 package is updated. Next step could be to put the package expression in `default.nix` in separate  files so that they can be generated independently.
