From: "SrEstegosaurio" <SrEstegosaurio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Fri, 11 Aug 2023 15:45:52 +0000
Message-ID: <238101.c1674996520@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1674996520
X-GitHub-Login: SrEstegosaurio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 



> Unsure if its the same issue, but I don't have that gnome portal enabled. Here's my logs:
> 
> Log
> You can find my config here: https://github.com/ashe/dotfiles.
> 
> When I try opening steam, it just endlessly sits on the 'log in screen' and no further output displays as shown below
> 
> ![image](https://user-images.githubusercontent.com/8940077/248332229-1ae6f537-0be7-46a3-aed4-8d274caa4450.png)

I'm having the exact same problem but only while in Wayland. If I open Steam on X11 it works fine.
The funniest part about that is that I'm usign the flatpak version. If trying to launch Steam from nixpkgs I don't get to see a window. Even more, I cannot close it. I can close the terminal from which I've launched it and still not closed.
