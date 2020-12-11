From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to start with "Couldn't find matching GLX visual"
Date: Fri, 11 Dec 2020 16:08:26 +0000
Message-ID: <106503.c743281894@nixpkgs.nixlore.dev>
In-Reply-To: <106503@nixpkgs.nixlore.dev>
References: <106503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106503#issuecomment-743281894
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better fix is to right-click on the game, go to properties, and put
`LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/run/opengl-driver-32/lib" %command%` in the launch options.
Its a steam issue since it only started to happen to me when steam updated and not with any system updates.
