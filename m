From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get Zink working
Date: Tue, 01 Nov 2022 19:32:16 +0000
Message-ID: <187791.c1299013055@nixpkgs.nixlore.dev>
In-Reply-To: <187791@nixpkgs.nixlore.dev>
References: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791#issuecomment-1299013055
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I recommend not using an overlay for mesa, there are way too many rebuilds.
> 
> Set `hardware.opengl.package/32` specifically instead and you will only have to rebuild mesa.

When I tried that, GDM and Gnome decided to no longer function. :(
