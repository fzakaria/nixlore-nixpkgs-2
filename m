From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.140 -> 0.0.141
Date: Thu, 27 Oct 2022 22:51:26 +0000
Message-ID: <197994.c1294208129@nixpkgs.nixlore.dev>
In-Reply-To: <197994@nixpkgs.nixlore.dev>
References: <197994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197994#issuecomment-1294208129
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I ran into this just now, the issue seems to be a missing `chrome_crashpad_handler`. It's a messy fix but I was able to fix it by just copying it from Electron 17: https://github.com/InternetUnexplorer/discord-overlay/blob/647652fcbeb05f8ce12953d03495d60a84d1e101/default.nix#L20-L23.~~

Edit: I missed that @Artturin already pointed this out, my bad. Setting `ELECTRON_ENABLE_STACK_DUMPING=true` definitely seems like a nicer solution anyway.
