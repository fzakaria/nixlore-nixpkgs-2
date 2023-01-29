From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: mangohud stopped working with soldier runtime beta
Date: Sun, 29 Jan 2023 16:45:25 +0000
Message-ID: <213366.c1407712777@nixpkgs.nixlore.dev>
In-Reply-To: <213366@nixpkgs.nixlore.dev>
References: <213366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213366#issuecomment-1407712777
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.steamos.cloud/steamrt/steamrt/-/wikis/Soldier-release-notes#soldier-depot-02023012389-steampipe-build-id-10384434 is new in the last couple of weeks.

Please report this to https://github.com/ValveSoftware/steam-runtime/ with full details, including the requested logs, and I'll look at it when I'm at work. I can't debug issues without logs.

If this is a regression between the default and client_beta branches of soldier, it would be great if you could provide a log for each branch so they can be compared. Please make it obvious which one is which!

Alternatively, this might be a regression triggered by a change in your packaged MangoHUD version (particularly if it has gained new dependencies since the version that worked as expected).
