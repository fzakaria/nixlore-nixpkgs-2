From: "JoNilsson" <JoNilsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase-gui doesn't start
Date: Sun, 05 May 2024 03:39:59 +0000
Message-ID: <177872.c2094568963@nixpkgs.nixlore.dev>
In-Reply-To: <177872@nixpkgs.nixlore.dev>
References: <177872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177872#issuecomment-2094568963
X-GitHub-Login: JoNilsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is indeed a bit of leg-work to get keybase services running on NixOS.  
Just ensure that `keybase service` & `kbfsfuse` are running.  You can then run the `keybase-gui` and login like normal.  
Keybase works seamlessly, and I haven't came across any issues.  
For my setup, I just execute a script that get's it all going with my window manager sub-system at session login. 

I wouldn't say that this qualifies as a bug though.  The ticket should probably be closed.
