From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start VLC on Wayland
Date: Fri, 07 Jul 2023 05:59:14 +0000
Message-ID: <155092.c1624789868@nixpkgs.nixlore.dev>
In-Reply-To: <155092@nixpkgs.nixlore.dev>
References: <155092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155092#issuecomment-1624789868
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS 23.05 and discovered that vlc prefers to use XWayland if `DISPLAY` var is set. If I unset `DISPLAY` then vlc starts in Wayland mode. 

Does anyone know how to make it to start on Wayland by default?
