From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Wed, 10 Feb 2021 05:19:45 +0000
Message-ID: <90152.c776449535@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-776449535
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @Alderaeney you are using Xorg or Wayland?
> > 
> > 
> > Xorg, in the issue I opened the problem was with GDM without wayland, but it doesn't work too on wayland, it seems that some component on which GDM relies to make prime render offload work updated around the time I opened the issue and broke support for prime offloading on GDM, I've seen the commits for GDM and there isn't any commits around that time, so I assume the problem is with another component.
> 
> On the weekend I will try to test with GDM (without wayland).

Hello guys, sorry for the broken promise here :(

@Alderaeney and @ishan9299 do you have dmesg logs?
