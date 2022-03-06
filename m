From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rhythmbox Python plugins don't work
Date: Sun, 06 Mar 2022 06:02:13 +0000
Message-ID: <140078.c1059901512@nixpkgs.nixlore.dev>
In-Reply-To: <140078@nixpkgs.nixlore.dev>
References: <140078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140078#issuecomment-1059901512
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error come from [here](https://github.com/GNOME/libpeas/blob/1d50694f770b12e1e7447d2c606a1e46533e34b7/loaders/python/peas-plugin-loader-python.c#L258). I think `libpeas` must be patched to initialize using given PATH and PYTHONPATH or `sys.path`.
