From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NVIDIA driver was unable to open 'libnvidia-glvkspirv.so.510.60.02'. This library is required at run time.
Date: Sat, 30 Apr 2022 02:25:58 +0000
Message-ID: <170788.c1113894997@nixpkgs.nixlore.dev>
In-Reply-To: <170788@nixpkgs.nixlore.dev>
References: <170788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170788#issuecomment-1113894997
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I figured it out, I'm an idiot, I was installing steam as a package ontop of having programs.steam.enable = true; 

having both created a system conflict!
