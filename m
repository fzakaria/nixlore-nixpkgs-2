From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Argyllcms udev rules do not work
Date: Mon, 07 Dec 2026 23:21:23 +0000
Message-ID: <201612.c7499317549@nixpkgs.nixlore.dev>
In-Reply-To: <201612@nixpkgs.nixlore.dev>
References: <201612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201612#issuecomment-7499317549
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argyllcms' 55-Argyll.rules now has the external usb_id/usb-db lines commented out and uses IMPORT{builtin}="usb_id", so adding argyllcms to services.udev.packages no longer trips the udev rules check.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
