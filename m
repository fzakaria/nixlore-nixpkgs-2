From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polari does not work
Date: Wed, 08 Dec 2021 19:45:19 +0000
Message-ID: <149685.c989140695@nixpkgs.nixlore.dev>
In-Reply-To: <149685@nixpkgs.nixlore.dev>
References: <149685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149685#issuecomment-989140695
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think Polari requires some D-Bus services, e.g. `services.telepathy.enable = true;`

I enabled it and it does not solve the problem.

If it needs services, a `services.polari.program.enable` option seem useful to start them.

>Also GNOME IRC is accessible over Matrix: https://matrix.to/#/#sysadmin:gnome.org

Thanks, that actually work. I tried to search for #sysadmin:irc.gnome.org
