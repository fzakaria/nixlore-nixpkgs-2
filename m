From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Thu, 15 Apr 2021 09:05:18 +0000
Message-ID: <119376.c820257807@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-820257807
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright - https://github.com/qutebrowser/qutebrowser/commit/febb921040b6670d9b1694a6ce55ae39384d1306 adds a `QUTE_QTWEBENGINE_VERSION_OVERRIDE`. If it's set incorrectly, the warning will still be logged (as the version parsed from the user agent is still the ultimate source of truth, and not affected by the override - only things that need to happen before the UA is available and thus are based on a pile of hacks are).
