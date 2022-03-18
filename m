From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: respect global dbusSupport flag
Date: Fri, 18 Mar 2022 02:12:07 +0000
Message-ID: <164157.c1071952334@nixpkgs.nixlore.dev>
In-Reply-To: <164157@nixpkgs.nixlore.dev>
References: <164157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164157#issuecomment-1071952334
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm marking this as draft while I reconsider my approach to the whole `dbusSupport` thing.

If I can get a stub-headers package to work, then an overlay with `{ dbus = dbus-stub-headers; }` instead of `{ dbusSupport = false; }` would have the same benefits without adding an extra parameter to so many packages.
