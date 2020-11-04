From: "yakman2020" <yakman2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Wed, 04 Nov 2020 21:15:22 +0000
Message-ID: <93327.c721979162@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-721979162
X-GitHub-Login: yakman2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I want to install Lua 5.0.x globally (assume I don't care about ANYTHING else)
> 
> I'm afraid I don't remember the prior art on this from when I used other distros: How is this done with `apt-get` and other common tools for installing programs globally?
```
apt-cache search python

:
: (gets a bunch of packages)

apt install python-3.6.3
```
'
Of course this is only completely robust in a container, since other projects may want python-3.7.8 and barf with 3.6.3.....
