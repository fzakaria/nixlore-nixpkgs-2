From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Control Center crashes when opening Mouse section
Date: Sun, 15 Oct 2023 17:06:29 +0000
Message-ID: <253928.c1763449342@nixpkgs.nixlore.dev>
In-Reply-To: <253928@nixpkgs.nixlore.dev>
References: <253928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253928#issuecomment-1763449342
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that it fails in a normal gnome session. I was assuming that gnome session added the same. Otherwise that'd mean g-c-c is missing the dependency for `wrapGAppsHook` to include...

And, what do you know, looks like g-c-c is missing the dependency to me. Waiting on compile but trying:

* https://github.com/coreyoconnor/nixpkgs/commit/930ef235ef2afc6ab2bca827221946a2677257b4
