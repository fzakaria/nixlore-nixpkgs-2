From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Mon, 29 Mar 2021 06:53:55 +0000
Message-ID: <113994.c809120531@nixpkgs.nixlore.dev>
In-Reply-To: <113994@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#issuecomment-809120531
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice finding !
> I was able to go further. Now I get to the login page, but I have no credentials. I see there is an option to authenticate with a reverse proxy, but if it is an option then how do I configure users when it is false?

As per https://github.com/janeczku/calibre-web#quick-start the default credentials are:

> Default admin login:
> Username: admin
> Password: admin123

Even with reverse auth proxy users still need to be created in the calibre-web itself, it just allows to bypass login screen.
