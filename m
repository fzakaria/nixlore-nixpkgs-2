From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: 0.57.1 -> 0.59.2, gst-plugins-base 1.18.4 -> 1.18.5
Date: Tue, 05 Oct 2021 16:56:38 +0000
Message-ID: <140545.c934589501@nixpkgs.nixlore.dev>
In-Reply-To: <140545@nixpkgs.nixlore.dev>
References: <140545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140545#issuecomment-934589501
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing 'dot' error was in the libnice package which now needs graphviz. It looks like the Archlinux team had the same issue when meson was updated so it probably has something to do with documentation generation.

https://github.com/archlinux/svntogit-packages/commit/828b95566501b9918d85937a41da85709f506004#diff-37538beb61ff63edebbf735dfcf39e5d732f49183d6beb097169d971875ca422
