From: "shaunsingh" <shaunsingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Nyxt_browser_fails_to_build_on_aarch64-darwin,_`Package_?= =?utf-8?q?=E2=80=98notify-osd-0.9.34=E2=80=99_is_unsupported_on_aarch64-d?= =?utf-8?q?arwin`?=
Date: Fri, 04 Feb 2022 04:32:11 +0000
Message-ID: <150460.c1029625031@nixpkgs.nixlore.dev>
In-Reply-To: <150460@nixpkgs.nixlore.dev>
References: <150460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150460#issuecomment-1029625031
X-GitHub-Login: shaunsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can just disable it on Darwin platforms. Looks like its a linux things: https://github.com/khurshid-alam/Notify-OSD

I'll mess around with the package and see if I can get it to build sometime soon
