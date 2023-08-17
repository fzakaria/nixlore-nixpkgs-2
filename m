From: "socherbyc" <socherbyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: Appimagelauncher
Date: Thu, 17 Aug 2023 02:06:32 +0000
Message-ID: <199452.c1681501749@nixpkgs.nixlore.dev>
In-Reply-To: <199452@nixpkgs.nixlore.dev>
References: <199452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199452#issuecomment-1681501749
X-GitHub-Login: socherbyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to [install using the deb installer](https://gist.github.com/socherbyc/019dba5281023b2c2b4329975a1dc655), but that program isn't very useful as it creates desktop files with `Exec=/home/user/Application/Foo.AppImage` instead of `Exec=appimage-run /home/user/Application/Foo.AppImage`.

So I created a [simple bash script that is similar to AppImageLauncher and put it on systemd](https://gist.github.com/socherbyc/a254ee26119ea0195634cf1c42eb7d51). It's not perfect, but it's working fine for me.
