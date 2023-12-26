From: "ez-pzz" <ez-pzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Tue, 26 Dec 2023 12:27:35 +0000
Message-ID: <160923.c1869509964@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1869509964
X-GitHub-Login: ez-pzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@larsivi 
> I then took the url that was opened in Firefox, copied it over in Vivaldi, then approved it there. This then opened up an xdg-open dialog (the link is jetbrains://) which when clicked on does absolutely nothing.

As I can see, [Jetbrains Toolbox from nixpks](https://github.com/NixOS/nixpkgs/blob/0b3d618173114c64ab666f557504d6982665d328/pkgs/applications/misc/jetbrains-toolbox/default.nix#L35) doesn't handle `jetbrains://` links at all. You can check `.desktop` in the archive from the official site and copy `MimeType=x-scheme-handler` section from it.
