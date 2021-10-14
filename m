From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver-text command missing
Date: Thu, 14 Oct 2021 11:19:29 +0000
Message-ID: <141183.c943261764@nixpkgs.nixlore.dev>
In-Reply-To: <141183@nixpkgs.nixlore.dev>
References: <141183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141183#issuecomment-943261764
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `xscreensaver-text` is not in my path, but hacks launched via XScreenSaver proper find text just fine. And the daemon source code implies that `libexec/xscreensaver` is indeed added to PATH in a normal situation.
