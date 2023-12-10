From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: use system install & simplify wrapper
Date: Sun, 10 Dec 2023 02:02:20 +0000
Message-ID: <260871.c1848833025@nixpkgs.nixlore.dev>
In-Reply-To: <260871@nixpkgs.nixlore.dev>
References: <260871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260871#issuecomment-1848833025
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I just noticed, that under wayland there is no icon in the kde taskbar.

I fixed the desktop file. Seems that on Wayland icon are always derived from desktop fiels:
https://nicolasfella.de/posts/fixing-wayland-taskbar-icons/

But I haven't tested this yet.
