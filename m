From: "x61s" <x61s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baloo on plasma5 indexes /nix and exclude list is not preserved
Date: Fri, 02 Oct 2020 18:56:45 +0000
Message-ID: <99120.c702903338@nixpkgs.nixlore.dev>
In-Reply-To: <99120@nixpkgs.nixlore.dev>
References: <99120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99120#issuecomment-702903338
X-GitHub-Login: x61s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI
It happened again and now I run `balooctl monitor` and it seems the problem has other cause then I thought. Baloo is trying to index one of my projects and there is an python virutal env directories inside. Look.

![Screenshot_20201003_004933](https://user-images.githubusercontent.com/198153/94959387-e84f6680-0512-11eb-9b32-6d169b77e435.png).

Two items cycled. Koversation is not running. And project has no opened files.

When I change something in KDE Search menu and pressing Apply this activity stops for a while. Does not matter what I do, any changes.
