From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.3 -> 1.0.4
Date: Mon, 19 Jun 2023 15:51:29 +0000
Message-ID: <238612.c1597416773@nixpkgs.nixlore.dev>
In-Reply-To: <238612@nixpkgs.nixlore.dev>
References: <238612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238612#issuecomment-1597416773
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog notes from upstream in case this causes a regression for someone and they want to refer back to this PR.
-     Updated bundled wine version to wine-xiv-git to 8.5.r4
-     Updated Mac FMV URL (this should fix some issues on new UNIX installs)
-     Updated parts of the interface to be more uniform
-     Added troubleshooting tab for common operations & fixes
-     Added the option to launch without 3rd-party plugins
-     Improved "IsIgnoringSteam" behaviour on steam deck


⚠️ Notice for Linux Users
This update is being gradually rolled out - the official flatpak release will be the first to recieve the update and is the best way to use XIVLauncher.Core on Linux. If you have installed the launcher from another package manager, you will have to wait for the maintainer to update the package themselves. @linux maintainers 

❗ Known Issue
In our efforts to update the build of Wine to something more recent, we have seen an issue with certain plugins that rely on WebSockets. (GoodFriend, ExtraChat, etc). Wine 8.1 and newer default the Windows Version set in Wine to Windows 10, which can break this functionality as it's not correctly implemented in Wine. 

If you're encountering network issues related to your plugins, you can set the winver back to Windows 7 from XIVLauncher's Wine settings tab by clicking the Wine Configuration box. Our next release will put the default back to Windows 7 unless we can sort out why this is happening and get it fixed in Wine.
