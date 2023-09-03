From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 116.0.3-1 -> 117.0-1
Date: Sun, 03 Sep 2023 15:17:39 +0000
Message-ID: <253050.c1704332004@nixpkgs.nixlore.dev>
In-Reply-To: <253050@nixpkgs.nixlore.dev>
References: <253050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253050#issuecomment-1704332004
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@squalus Upstream now fetches the settings files from Codeberg[^1][^2], so these[^3] paths are now missing.

Edit: ah–I see you already have this on your radar (https://github.com/NixOS/nixpkgs/issues/252276).

[^1]: https://gitlab.com/librewolf-community/browser/source/-/commit/69e00a14887dff1c8dbd17f3de4d83b9a9fb80be
[^2]: https://gitlab.com/librewolf-community/browser/source/-/commit/1403fa021d7e0c6b41432db73232ffac1f155c2d
[^3]: https://github.com/NixOS/nixpkgs/blob/688692b6fd048b4bf44641130733f29123f79a5b/pkgs/applications/networking/browsers/librewolf/librewolf.nix#L32
