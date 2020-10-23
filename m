From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 82 and firefox-bin 82 do not run under Wayland when LTO is enabled
Date: Fri, 23 Oct 2020 00:19:18 +0000
Message-ID: <101429.c714832221@nixpkgs.nixlore.dev>
In-Reply-To: <101429@nixpkgs.nixlore.dev>
References: <101429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101429#issuecomment-714832221
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, disabling LTO did the trick. I'll open a PR disabling it again and then we can go ahead and figure out why it is causing this regression.
