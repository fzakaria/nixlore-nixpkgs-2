From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Tue, 29 Nov 2022 06:05:05 +0000
Message-ID: <189542.c1330130401@nixpkgs.nixlore.dev>
In-Reply-To: <189542@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#issuecomment-1330130401
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't encountered an error when running. Just to be sure, I rebuilt the package and still didn't encountered one. Just to be **extra** sure, I also rebased it to master and still no error.

Judging from the traceback, I'm guessing you don't have a background wallpaper set? (I don't know if that's possible with GNOME.) The [`get_default_wallpaper`](https://github.com/GradienceTeam/Gradience/blob/866398fe8408a6c62c0081b176162f433c999756/gradience/ui/window.py#L74-L94) function seems to be where the main source of that error.
