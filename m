From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.3.0 -> 1.4.0
Date: Sat, 30 Oct 2021 09:04:16 +0000
Message-ID: <143345.c955177174@nixpkgs.nixlore.dev>
In-Reply-To: <143345@nixpkgs.nixlore.dev>
References: <143345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345#issuecomment-955177174
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmm, everything is working, however the admin user password seems to be different from the one supplied.
I want to debug but don't know how to get an environment with all the same environment variables and a tty.
It seems I should use `systemd-run`, if anybody knows how to use it, I am interested.
with elixir I can get a remote console into the running program to check what went wrong. I just don't know how to use systemd-run. I'll have a look in more details tomorrow.
