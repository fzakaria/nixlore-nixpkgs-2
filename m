From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.2
Date: Sat, 07 Nov 2020 16:10:16 +0000
Message-ID: <92401.c723463855@nixpkgs.nixlore.dev>
In-Reply-To: <92401@nixpkgs.nixlore.dev>
References: <92401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92401#issuecomment-723463855
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.3.2.3 now uses `$LIB` to load the appropriate library when compiled with `-Dappend_libdir_vkbasalt=true`. This would be a better way to handle both 32bit & 64bit library loading, but it doesn't currently work on NixOS: https://github.com/NixOS/nixpkgs/issues/101597.

For now, I will just close this PR and reopen a new one once https://github.com/NixOS/nixpkgs/issues/101597 is fixed.
