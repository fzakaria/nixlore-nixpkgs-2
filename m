From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Sat, 19 Nov 2022 09:27:02 +0000
Message-ID: <169201.c1320844001@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1320844001
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work for me as well on latest nixos-unstable.
But to just add the google account starting gnome settings with `env XDG_DATA_DIRS= gnome-control-center` did the job.
