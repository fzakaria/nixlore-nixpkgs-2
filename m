From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: set QT_QPA_PLATFORM=xcb
Date: Fri, 07 Apr 2023 16:17:29 +0000
Message-ID: <224969.c1500430901@nixpkgs.nixlore.dev>
In-Reply-To: <224969@nixpkgs.nixlore.dev>
References: <224969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224969#issuecomment-1500430901
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My question is if there is any difference between setting or not setting this option. On the worst hypothesis we can add a guard option `steQtQpaPlatformAsXCB` (sorry no good ideas for names now).

How do I provide additional information, if needed? The difference from an end-user perspective is in my case, that it runs fine with the option set and not without it.

I'm okay with any solution that lets me use FreeCAD on wayland without repcompiling, let me know what you decide on or how it should be done. I opened the PR this way, because I saw the option being set in quite a lot of other packages
