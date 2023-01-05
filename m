From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add aarch64-darwin and x86_64-darwin to platforms
Date: Thu, 05 Jan 2023 21:00:31 +0000
Message-ID: <209197.r1238041144@nixpkgs.nixlore.dev>
In-Reply-To: <209197@nixpkgs.nixlore.dev>
References: <209197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209197#pullrequestreview-1238041144
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this package can be built from source on macOS: #209224

Meanwhile, it looks good to add a qbittorrent-bin on macOS. The main reason is that Qt 6 on macOS is in a very immature state (no support for qmake in sandbox, for example), so qBittorrent might not build on darwin after the transition to Qt 6.
