From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: switch to release tarball & fix cross shebang
Date: Sat, 27 Nov 2021 03:51:35 +0000
Message-ID: <147560.c980496343@nixpkgs.nixlore.dev>
In-Reply-To: <147560@nixpkgs.nixlore.dev>
References: <147560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147560#issuecomment-980496343
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diffoscope https://gist.github.com/Artturin/4edc5d6bc3f2f2afbf0d4edffa2d45e1

cross-compiles and boots in a `.#nixosConfigurations.vm.config.system.build.vmWithBootLoader`
