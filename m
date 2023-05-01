From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: update, switch to qt6, clean up, etc
Date: Mon, 01 May 2023 12:33:09 +0000
Message-ID: <228872.c1529670112@nixpkgs.nixlore.dev>
In-Reply-To: <228872@nixpkgs.nixlore.dev>
References: <228872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228872#issuecomment-1529670112
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using sway and also tried adding qtwayland to my user packages and system packages, but in both cases, it didn’t find the plugin.

It’s possible that there is something wrong with my configuration, because I had the same problem with Anki. However, other people had the same problem which lead to the inclusion of qtwayland in the build inputs ([reasoning](https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1484279937), including references to discussions about similar problems).
