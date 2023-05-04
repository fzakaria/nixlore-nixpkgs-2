From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix some deps
Date: Thu, 04 May 2023 00:00:45 +0000
Message-ID: <226451.c1533896008@nixpkgs.nixlore.dev>
In-Reply-To: <226451@nixpkgs.nixlore.dev>
References: <226451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226451#issuecomment-1533896008
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh lol. Just retested with `programs.steam.package = pkgs.steam-small` with and without this PR, and yeah, SteamVR only works with the PR.
