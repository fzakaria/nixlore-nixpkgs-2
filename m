From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: unbreak on aarch64-linux
Date: Thu, 16 Mar 2023 14:22:09 +0000
Message-ID: <221485.c1472076516@nixpkgs.nixlore.dev>
In-Reply-To: <221485@nixpkgs.nixlore.dev>
References: <221485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221485#issuecomment-1472076516
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change doesn't look valid given that #108305 is still open. gcc 9 won't build tdesktop/kotatogram-desktop due to ICE in various C++20 features support.
