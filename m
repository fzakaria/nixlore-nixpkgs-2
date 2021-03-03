From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Launching either Brave, Chromium, or Kitty freezes the system with loud CPU fan on latest unstable
Date: Wed, 03 Mar 2021 13:25:12 +0000
Message-ID: <111657.c789711920@nixpkgs.nixlore.dev>
In-Reply-To: <111657@nixpkgs.nixlore.dev>
References: <111657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111657#issuecomment-789711920
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa could e.g. trigger GPU bugs but IMO it's always the kernel diver's fault.
In any case: This should be a kernel bug/issue but debugging those is often very difficult.
You could e.g. allow pinging your system and see if it still responds when this happens (in which case it's likely only the GPU module that's affected). And I'd also set `kernel.sysctl."kernel.sysrq" = 1;` (or similar) and try to regain control of the keyboard (https://en.wikipedia.org/wiki/Magic_SysRq_key - R for unraw and then switch to a different tty).
Anyway, this might help to get started but unfortunately I don't have time/motivation help with such issues. Good luck ;)
