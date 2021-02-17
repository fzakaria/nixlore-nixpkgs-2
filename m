From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] plasma5: 5.20 -> 5.21
Date: Wed, 17 Feb 2021 19:59:22 +0000
Message-ID: <110536.c780816414@nixpkgs.nixlore.dev>
In-Reply-To: <110536@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536#issuecomment-780816414
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this wait for 5.21.1, or at least backport https://invent.kde.org/plasma/plasma-desktop/-/merge_requests/353?
It's a fix for https://bugs.kde.org/show_bug.cgi?id=431923 (`KeyboardRepeating` migration to `KeyRepeat` incorrectly disabled key repeating when it was previously enabled).

Arch users hit already*, and IIUC once the incorrect config upgrade runs, there's not enough information left around to undo it (so every user would have to go to System Settings manually and re-enable key repeating).

I'm not aware of other bugs but it might be a good idea to do a quick check for anything recently reported for 5.21.0

<hr/>

\* specifically heard about it from @DianaNites, thanks a lot for the tip!
