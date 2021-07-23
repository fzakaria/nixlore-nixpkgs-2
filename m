From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Proton games don't start anymore
Date: Fri, 23 Jul 2021 01:56:52 +0000
Message-ID: <130699.c885347971@nixpkgs.nixlore.dev>
In-Reply-To: <130699@nixpkgs.nixlore.dev>
References: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699#issuecomment-885347971
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying Rocket League through Proton, and while I do get a window, it's black and closes about 15 seconds after launching. The previous_release workaround for Steam Linux Runtime (Soldier) does not work for me. I'm trying it with Proton 5.0. Should I open a separate issue for this, given that a window does indeed open? 

Also, I launched Steam with the right env vars (G_MESSAGES_DEBUG=all STEAM_LINUX_RUNTIME_VERBOSE=1 STEAM_LINUX_RUNTIME_LOG=1 steam) but I'm not getting a log in common/SteamLinuxRuntime_soldier/var, I only got this Steam log: https://pastebin.com/fUwHmwGc.
