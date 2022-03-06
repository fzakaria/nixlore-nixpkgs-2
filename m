From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome/chromium doesn't launch correctly and breaks other running programs
Date: Sun, 06 Mar 2022 12:58:32 +0000
Message-ID: <162499.c1059958273@nixpkgs.nixlore.dev>
In-Reply-To: <162499@nixpkgs.nixlore.dev>
References: <162499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162499#issuecomment-1059958273
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was hesitant to ping you since you dont use chrome but I also have the issue with chromium @primeos

No problem, you can always ping me (it's even useful for me to know about these issues). I just often lack time to help :o And in this case I cannot reproduce it (everything's working fine on my setup - but I'm e.g. using Wayland without XWayland) so I'm afraid you're on your own.

> Maximum number of clients reached

That could come from PulseAudio (directly or via `services.pipewire.pulse.enable`). I'm not sure though but it seems familiar.
Not sure about the other errors, maybe it's even a bigger resource exhaustion problem.

Are you by any chance running a hardened Linux kernel or using a special audio configuration?
