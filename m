From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Thu, 14 Sep 2023 15:46:14 +0000
Message-ID: <254798.c1719707899@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1719707899
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use the `nixos-unstable` branch specifically in my flake, any ETA on when that branch will get the update pushed?

Depends on how fast stuff ends up rebuilding, I'd expect within 1-2 days at the latest. It's all in automation's hands at this point, unless there's somehow a breakage we didn't notice.

You can switch to `nixos-unstable-small` which already has it (but might require you to do more rebuilds from source), or follow https://nixpk.gs/pr-tracker.html?pr=254775 for the status of the fix.
