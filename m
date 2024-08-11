From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp isn't working
Date: Sun, 11 Aug 2024 17:26:58 +0000
Message-ID: <213177.c2282831763@nixpkgs.nixlore.dev>
In-Reply-To: <213177@nixpkgs.nixlore.dev>
References: <213177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213177#issuecomment-2282831763
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the warp-taskbar, you'll need to be using the provided user systemd service, see https://github.com/NixOS/nixpkgs/pull/323580 . @musjj even after enabling the cloudflare-warp service you'll need to connect with warp-cli or using the taskbar menu. (and register with your zero trust org if you're using it as a zero trust client.) I think this issue should be closed in favor of more specific issues with the package/module.

![image](https://github.com/user-attachments/assets/36f95ad4-85d2-4456-abca-0d856f70286d)
