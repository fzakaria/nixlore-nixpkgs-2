From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Wed, 27 Aug 2025 14:01:57 +0000
Message-ID: <160289.c3228343599@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-3228343599
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this in NixOS 25.05. I think I might have provoked the issue by hibernating the laptop during Nix operations? Doing `systemctl stop nix-daemon; pkill nix-store; pkill nix-daemon; sudo systemctl start nix-daemon` recovered the system.

Is there a corresponding upstream (Nix) issue?
