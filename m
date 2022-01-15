From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prosody security
Date: Sat, 15 Jan 2022 00:51:24 +0000
Message-ID: <155039.c1013564694@nixpkgs.nixlore.dev>
In-Reply-To: <155039@nixpkgs.nixlore.dev>
References: <155039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155039#issuecomment-1013564694
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we backport both commits? The tests seems broken on 21.11 as well.

Also reading their announcement, our jitsi module is affected by this, since I added websocket support to it in https://github.com/NixOS/nixpkgs/pull/133141 and enabled it by default -.-
