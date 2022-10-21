From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Fri, 21 Oct 2022 07:31:39 +0000
Message-ID: <196994.c1286572447@nixpkgs.nixlore.dev>
In-Reply-To: <196994@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#issuecomment-1286572447
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador said...

> Did you test it?

Of course! :smile: 

> I took it out, since the Exec line changed to a relative call

If you look at the second screenshot in #196981 you'll see that I grep the `Exec` line in the desktop file for Writer, it has `libreoffice7.3` as the binary name, which does not exist in the `bin` directory.

> Also the desktop files of this update work without issues on my i3 system.

I'm using i3 too, without this fix, I can't launch LibreOffice apps via rofi.

> Obviously sometimes it isn't libreoffice but the -dev version.

Does putting back the code in this fix not cover that already?
