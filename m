From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam / gtk+3 broken on master
Date: Thu, 08 Apr 2021 01:43:18 +0000
Message-ID: <118155.c815384911@nixpkgs.nixlore.dev>
In-Reply-To: <118155@nixpkgs.nixlore.dev>
References: <118155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118155#issuecomment-815384911
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unless something is pulling 32bit packages...
> 
> buildFHSUserEnv has a `multiPkgs` argument, which will build both 64 and 32 bit versions of everything defined. This was done because many games require 32bit versions of some libraries to be available.

I believe Steam itself is 32-bit, unless that changed in recent years.

> The issue seems to have been fixed upstream: https://gitlab.gnome.org/GNOME/tracker/-/commit/57386f7e5a722a4b24ec503cb4cf1da57b44588c

Any idea how long it will take until that makes it into a release? Should we keep it as a patch against 3.1.1 in the meanwhile?
