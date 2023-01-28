From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdt: separate buildInputs and add wayland package
Date: Sat, 28 Jan 2023 22:00:30 +0000
Message-ID: <210795.c1407496994@nixpkgs.nixlore.dev>
In-Reply-To: <210795@nixpkgs.nixlore.dev>
References: <210795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210795#issuecomment-1407496994
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build on darwin and aarch64-linux, can you set meta.platforms and meta.broken as needed ?

Also does the package need both clang and gcc or can it use clangStdenv instead of adding clang in nativeBuildInputs?
