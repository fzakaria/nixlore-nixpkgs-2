From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.2105 -> 1.7.2731, support Vulkan
Date: Wed, 04 May 2022 11:26:24 +0000
Message-ID: <164741.c1117199891@nixpkgs.nixlore.dev>
In-Reply-To: <164741@nixpkgs.nixlore.dev>
References: <164741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164741#issuecomment-1117199891
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it does work with `GDK_BACKEND=x11` on Wayland, I am in favor of merging the PR. The other changes are a great improvements. Since PCSX2 has always been a bit of a problem child, especially the move to x86_64 will help a lot.

In case it does not work on wayland at all—I am not running Wayland (nvidia) and cannot test/fix it—it depends on how soon the transition to QT will be made. If it is soon then let’s wait, if it is going to take longer than lets merge it and maybe someone else can help fixing it.

If I understood it correctly, it does work on Wayland by forcing the use of XWayland? If so, lets merge it.
