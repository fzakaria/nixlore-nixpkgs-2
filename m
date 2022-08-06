From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: unconditionally disable guileSupport on bootstrap
Date: Sat, 06 Aug 2022 15:32:25 +0000
Message-ID: <181536.c1207234666@nixpkgs.nixlore.dev>
In-Reply-To: <181536@nixpkgs.nixlore.dev>
References: <181536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181536#issuecomment-1207234666
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cmake` does something similar with `isBootstrap` variable (for `darwin` targets). It defines a separate `cmakeMinimal` attribute.
