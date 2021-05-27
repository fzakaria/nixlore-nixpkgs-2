From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: set dbus default for firefox
Date: Thu, 27 May 2021 03:39:28 +0000
Message-ID: <123777.c849294586@nixpkgs.nixlore.dev>
In-Reply-To: <123777@nixpkgs.nixlore.dev>
References: <123777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123777#issuecomment-849294586
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was assuming firefox on X11 listened on dbus as well...

i'm assuming we have more X11 users, so this should probably be reverted
and this change made it into the 21.05 branch so it'll need a backport

wayland users can still set the `MOZ_DBUS_REMOTE` environmental variable before calling element-desktop, or try the workaround mentioned in the 57602 issue comment linked in the initial comment here
