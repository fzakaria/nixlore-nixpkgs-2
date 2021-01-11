From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Mon, 11 Jan 2021 00:23:40 +0000
Message-ID: <108738.c757570792@nixpkgs.nixlore.dev>
In-Reply-To: <108738@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#issuecomment-757570792
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would the game directory selection normally open a GTK / Qt file dialog? You might need to specify some of the environment variables that are normally set in `wrapGAppsHook` or `wrapQtAppsHook`.

Yeah, that was it. I went ahead and put zenity and kdialog in the PATH and it is working now.
