From: "Halfarne" <Halfarne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron app (Obsidian) launches black screen
Date: Thu, 17 Aug 2023 14:59:57 +0000
Message-ID: <249287.c1682439990@nixpkgs.nixlore.dev>
In-Reply-To: <249287@nixpkgs.nixlore.dev>
References: <249287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249287#issuecomment-1682439990
X-GitHub-Login: Halfarne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing the `~/.config/obsidian/GPUCache/` it still didn't work
I tried to run obsidian with `--disable-gpu` mentioned as a workaround in #244742 in https://discussion.fedoraproject.org/t/chromium-based-browsers-display-garbled-web-pages-after-mesa-is-updated/83438 and it worked.
