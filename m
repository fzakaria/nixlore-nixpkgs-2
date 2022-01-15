From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop crashes when using command-line switches to enable wayland
Date: Sat, 15 Jan 2022 18:06:13 +0000
Message-ID: <155050.c1013727276@nixpkgs.nixlore.dev>
In-Reply-To: <155050@nixpkgs.nixlore.dev>
References: <155050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155050#issuecomment-1013727276
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: From the linked upstream issue it unfortunately seems like we cannot really do something about it yet (unless I missed something). I'll push a workaround / partial fix for the meantime that should help but there are still some other issues left (not sure if they're new or not since I still used `--disable-gpu` on my test setup which used to "fix" some of them, IIRC).
