From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.1.10 -> 1.1.11
Date: Sun, 14 Aug 2022 20:41:19 +0000
Message-ID: <186705.c1214445306@nixpkgs.nixlore.dev>
In-Reply-To: <186705@nixpkgs.nixlore.dev>
References: <186705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186705#issuecomment-1214445306
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither ddnet nor vulkan-caps-viewer are regressions. ddnet is waiting on some SDK changes before I fix the build. I tried to get vulkan-caps-viewer to build, but it just hangs and continues to allocate memory without showing a window.
