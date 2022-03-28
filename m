From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop-appimage: refactor - added desktop entry
Date: Mon, 28 Mar 2022 18:20:10 +0000
Message-ID: <165848.c1080989729@nixpkgs.nixlore.dev>
In-Reply-To: <165848@nixpkgs.nixlore.dev>
References: <165848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165848#issuecomment-1080989729
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it to use `appimageTools.extractType2` to get the image instead of fetching the entire repo from github.
Also using the `makeDesktopItem`function.
