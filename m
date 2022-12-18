From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RetroArch UI missing icons / looks ugly
Date: Sun, 18 Dec 2022 13:59:04 +0000
Message-ID: <206696.c1356804899@nixpkgs.nixlore.dev>
In-Reply-To: <206696@nixpkgs.nixlore.dev>
References: <206696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206696#issuecomment-1356804899
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started a PR in https://github.com/NixOS/nixpkgs/pull/206707, however as I said I got in the ugly issue where `retroarch` itself needs a patch to point out the assets directory to the `symlinkJoin` path, however I don't have a good way to get the path from `symlinkJoin` instead of `retroarch` itself. See [this](https://github.com/NixOS/nixpkgs/blob/88d06b6576ec64e50334e3395ca4af2e73fa8c40/pkgs/applications/emulators/retroarch/wrapper.nix#L20-L22) comment here for more details.

Helps are welcome to fix this issue.
