From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock isn't added to `/etc/pam.d` by default
Date: Sat, 30 Oct 2021 09:27:25 +0000
Message-ID: <143365.c955180091@nixpkgs.nixlore.dev>
In-Reply-To: <143365@nixpkgs.nixlore.dev>
References: <143365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143365#issuecomment-955180091
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot about the second line for `environment.systemPackages`. In that case `programs.swaylock.enable` might be worth it. I just wish we had better formal policies that document when it's worth to add a new module (because we obviously do not want new modules for every single package). The best option might be to just open a PR and hope that it gets a few reviews.
