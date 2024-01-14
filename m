From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] edac-utils: unstable-2015-01-07 -> unstable-2023-01-30
Date: Sun, 14 Jan 2024 12:05:36 +0000
Message-ID: <234603.c1890933046@nixpkgs.nixlore.dev>
In-Reply-To: <234603@nixpkgs.nixlore.dev>
References: <234603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234603#issuecomment-1890933046
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adds `perl` to `buildInputs` so that shebang is fixed in `edac-ctl` command,

Please add this info as a comment next to `perl` so that people know why it's there and won't remove it thinking it unnecessary (the upstream project does not seem to explicitly explain the dependency in README or otherwise).
