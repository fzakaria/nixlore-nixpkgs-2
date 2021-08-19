From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TigerVNC: .vncserver-wrapped: couldn't find "xinit" on your PATH.
Date: Thu, 19 Aug 2021 15:03:07 +0000
Message-ID: <109500.c901990922@nixpkgs.nixlore.dev>
In-Reply-To: <109500@nixpkgs.nixlore.dev>
References: <109500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109500#issuecomment-901990922
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is only a poor workaround, but you can use

    xinit /home/user/.vnc/xstartup -- $(realpath $(which Xvnc)) :1 PasswordFile=/home/user/.vnc/passwd

to get a vncserver running similarly as before.
