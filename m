From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Sun, 19 Sep 2021 19:18:03 +0000
Message-ID: <138418.c922522762@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-922522762
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I guess `mainProgram` could be considered "taken" with the specific meaning that it already has. `exe` would be a short and sweet alternative.~
I find `"${hello.exe} >$out"` oddly satisfying.

EDIT: I wasn't paying attention. It's in `meta`, so `passthru.mainProgram` _is_ an option, albeit a verbose one. Clear names are generally preferable, but I suppose this could be an exception where the cost of brevity is minimal.
