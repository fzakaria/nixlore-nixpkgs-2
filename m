From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.21.0 -> 1.22.0
Date: Wed, 19 Apr 2023 14:26:40 +0000
Message-ID: <226283.c1514837075@nixpkgs.nixlore.dev>
In-Reply-To: <226283@nixpkgs.nixlore.dev>
References: <226283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226283#issuecomment-1514837075
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, it actually crashes (at startup) for me™, using `system.replaceRuntimeDependencies`. Probably *something* is needed to trigger the crash, I haven't go deep into it yet.

Screenshot showing `MozCrashReason: warning: queue 0x7fe5d4ece6d0 destroyed while proxies still attached:`
https://user-images.githubusercontent.com/20080233/233104499-873f9db4-3a26-408b-a4e8-79cb041c8821.png
