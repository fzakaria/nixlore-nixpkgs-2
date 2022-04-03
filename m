From: "ThePurox" <ThePurox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jitsi meet sometimes breaks after switch
Date: Sun, 03 Apr 2022 09:02:58 +0000
Message-ID: <117212.c1086817362@nixpkgs.nixlore.dev>
In-Reply-To: <117212@nixpkgs.nixlore.dev>
References: <117212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117212#issuecomment-1086817362
X-GitHub-Login: ThePurox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `systemd.services.prosody.reloadIfChanged = true;` to the configuration fixed the problem for me.
So I added a PR to fix this for everyone.
