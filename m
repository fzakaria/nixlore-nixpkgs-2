From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] appimageTools: add libmpg123 to the environment
Date: Sat, 27 Jan 2024 04:44:43 +0000
Message-ID: <258852.c1912986823@nixpkgs.nixlore.dev>
In-Reply-To: <258852@nixpkgs.nixlore.dev>
References: <258852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258852#issuecomment-1912986823
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i skipped making an account, play offline results in "No Melee ISO file specified" i don't have such a file
`appimage-run ~/.config/Slippi\ Launcher/netplay/Slippi_Online-x86_64.AppImage` indeed fails with `libsndfile.so.1: undefined symbol: mpg123_info2`

and this change indeed fixes that
