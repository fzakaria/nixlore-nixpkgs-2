From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Tue, 20 Jul 2021 18:21:11 +0000
Message-ID: <108598.c883600227@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-883600227
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I just hit that bug. Yeah it seems it's separate.
So it seems currently we have a few different bugs with steam:

#130699, which seems to be an issue with an update to the steam soldier runtime not working on NixOS
#126428, which is an issue with Vulkan/related environment variables

and maybe more that I haven't seen or personally hit.
