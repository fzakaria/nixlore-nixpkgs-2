From: "ngaro" <ngaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Tue, 03 Feb 2026 16:13:26 +0000
Message-ID: <131353.c3842252332@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-3842252332
X-GitHub-Login: ngaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is now in the official `master` branch and I deleted my branch. If you followed the multiple-branch instructions you can use `github:nixos/nixpkgs/master` as 2nd branch instead of mine.

Or way better, Just use 1 branch and wait a bit:
- If you are using  `unstable` you will get the fix in a couple of hours or at most days.
- If you are using the stable 25.11: A PR has been sent to `25.11` that will (hopefully) be merged rather soon
- If you are on an older version: Sorry... The backport is only to 25.11. You might want to upgrade...
