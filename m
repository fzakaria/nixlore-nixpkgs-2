From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Fri, 03 Sep 2021 17:34:57 +0000
Message-ID: <136101.c912699282@nixpkgs.nixlore.dev>
In-Reply-To: <136101@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#issuecomment-912699282
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, sorry for not responding. I thought I will get a notification.
Secondly, I'm noob, why do we need recurseIntoAttrs here if module itself doesn't get exported into all_packages? I couldn't find any documentation about this method so I don't really understand it's behaviour, but it just adds additional field in the attrset which will get instantly thrown by inherit, won't it?
And, again about Wayland. I've digged through Nixpkgs and found out that usually they set `QT_QPA_PLATFORM=xcb` to fix Wayland failures. Can you check if this helps? Or maybe I should just try installing Sway in the VM...
