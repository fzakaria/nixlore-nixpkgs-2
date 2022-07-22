From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Fri, 22 Jul 2022 03:34:47 +0000
Message-ID: <175510.c1192144561@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1192144561
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the _fix_ was to use `symlinkJoin` to give it all the files it needs

Yeah I hear you, unfortunately something about qmake didn't like symlinks. This was the first approach I took but it unfortunately didn't work out. I am assuming qmake was just programmed to expect regular files. :frowning_face:
