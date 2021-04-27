From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Tue, 27 Apr 2021 12:15:28 +0000
Message-ID: <120526.c827559430@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-827559430
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also gave PrivateUsers a shot, though I could imagine that to be breaking things, like file permissions here and there.
> 
> Yeah, so this broke privilege elevation through capabilities. Let's leave this out for now.

I also don't really consider this a security feature to be honest.
