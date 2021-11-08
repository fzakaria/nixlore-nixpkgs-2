From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: 2.8.0 -> 3.2.1
Date: Mon, 08 Nov 2021 12:15:54 +0000
Message-ID: <133050.c963093822@nixpkgs.nixlore.dev>
In-Reply-To: <133050@nixpkgs.nixlore.dev>
References: <133050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133050#issuecomment-963093822
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this version needs more libs in the lib path...
> 
> ```
> libXrender
> fontconfig.lib 
> freetype 
> systemd
> libpulseaudio
> ```
> 
> by adding these to the "packages" list used for making "libpath" (and into the import on the top), you can make this version work First time ever trying something like this, I didn't even knew anything about binaries. spent all night, learning everything related and got it fixed
> 
> Hope this helps...

Nice, thanks.
