From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Mon, 21 Feb 2022 02:31:15 +0000
Message-ID: <161005.c1046412589@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#issuecomment-1046412589
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation for this change is to have emacs/generic.nix honor the systemdSupport and dbusSupport attrs, like many other nixpkgs expressions do.

Emacs has compile-time logic to support building with or without each of these packages.  This patch exposes that functionality to nix users, doing so via widely-standardized attrs which can be set at the nixpkgs-wide level -- for example, in ~/.config/nixpkgs/config.nix.
