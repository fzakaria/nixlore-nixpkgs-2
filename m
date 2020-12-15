From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-run: can't use MIT shared memory
Date: Tue, 15 Dec 2020 03:55:42 +0000
Message-ID: <104412.c745035759@nixpkgs.nixlore.dev>
In-Reply-To: <104412@nixpkgs.nixlore.dev>
References: <104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104412#issuecomment-745035759
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error a while back with a Steam game itself not being able to access X shared memory (Titanfall 2 on Proton), but it seems to have disappeared on the latest master (`nixos-21.03pre252388.069f183f16c`). Are you able to reproduce this there?

If so, I would check if `/dev/shm` is still accessible within the Steam FHS environment.
