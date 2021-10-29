From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock isn't added to `/etc/pam.d` by default
Date: Fri, 29 Oct 2021 21:05:17 +0000
Message-ID: <143365.c955047384@nixpkgs.nixlore.dev>
In-Reply-To: <143365@nixpkgs.nixlore.dev>
References: <143365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143365#issuecomment-955047384
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I see no good way to fix this. We could add a Swaylock module but I don't think that makes sense as users could just set `security.pam.services.swaylock = {};` themselves (vs. `programs.swaylock.enable = true`).

Maybe a note in the description of the Swaylock package would help?
