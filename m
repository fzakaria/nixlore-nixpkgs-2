From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop from nixos-unstable can't open links
Date: Wed, 26 May 2021 18:28:23 +0000
Message-ID: <120228.c849019126@nixpkgs.nixlore.dev>
In-Reply-To: <120228@nixpkgs.nixlore.dev>
References: <120228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120228#issuecomment-849019126
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could this have been revolved by #123777?

This commit actually breaks opening links for me since I updated this morning. Manually launching element without the MOZ_DBUS_REMOTE variable makes links work again.
(I'm using X11)
