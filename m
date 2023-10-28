From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sat, 28 Oct 2023 09:25:40 +0000
Message-ID: <255688.c1783758815@nixpkgs.nixlore.dev>
In-Reply-To: <255688@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#issuecomment-1783758815
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now you have the binary in $out/lib, which means it won't be on PATH by default

what is the difference between a symbolic in bin that leads to the main script in lib (current) and the main script in bin? I would do it the second way, but I can’t/don’t fully understand how to import scripts from lib while in bin
