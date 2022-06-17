From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startx display manager does not support autoLogin.
Date: Fri, 17 Jun 2022 08:08:55 +0000
Message-ID: <177924.c1158613822@nixpkgs.nixlore.dev>
In-Reply-To: <177924@nixpkgs.nixlore.dev>
References: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924#issuecomment-1158613822
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

startx is not a display manager in the traditional sense, it only makes `startx` available for running an X session from a tty. you'll have to set autologin in your tty config instead and add `startx` to the appropriate shell startup file to get the desired effect.
