From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lens becomes unresponsive when trying to download logs.
Date: Wed, 19 May 2021 15:59:33 +0000
Message-ID: <123688.c844242599@nixpkgs.nixlore.dev>
In-Reply-To: <123688@nixpkgs.nixlore.dev>
References: <123688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123688#issuecomment-844242599
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think it can create them as root (apart if it's setuid but I dont see why it would be and I dont think it is the case). Also all the files belong to me. I haven't looked into but it calls rmdir while there are still files there so that could be it.

I am curious, coudl you reproduce the issue about downloading the logs ?

NB: thanks for packaging it, this software is really awesome.
