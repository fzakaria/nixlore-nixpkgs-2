From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: swhkd
Date: Wed, 13 Jul 2022 01:14:03 +0000
Message-ID: <180942.c1182653135@nixpkgs.nixlore.dev>
In-Reply-To: <180942@nixpkgs.nixlore.dev>
References: <180942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180942#issuecomment-1182653135
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a WIP here https://github.com/danielphan2003/flk/tree/4ec3c59ed5d3ab1f9d7341dc9d6197c9f84adc37/pkgs/applications/window-managers/swhkd. Here is some TODOs:
- [ ] Get swhkd to terminate without needing sudo (`pkill -HUP swhkd` doesn't help)
- [ ] Add a proper module
- [ ] Set specific keyboards to listen to (`swhkd --device ...`)
- [ ] Notice if swhkd doesn't work after USB devices have changed and restart the service automatically (`serviceConfig.Restart = "always"`?)
- [ ] Double check how the polkit action is installed
- [ ] Clean up chmods and path substituting commands

Even though it is kinda stable enough for me, I would love to have any suggestions for progress.
