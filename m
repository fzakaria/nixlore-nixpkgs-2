From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg.*: update all individual apps
Date: Mon, 03 Jul 2023 12:41:47 +0000
Message-ID: <241012.c1618188428@nixpkgs.nixlore.dev>
In-Reply-To: <241012@nixpkgs.nixlore.dev>
References: <241012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241012#issuecomment-1618188428
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao 
That script does not seem to pick up `xkeyboard-config` releases because those are apparently located in a subfolder: https://xorg.freedesktop.org/releases/individual/data/xkeyboard-config/

Therefore, we are currently running version 2.33, which is 2 years old.
