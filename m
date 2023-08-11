From: "theshatterstone" <theshatterstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: display fixed at 1024x768 on wayland
Date: Fri, 11 Aug 2023 08:36:12 +0000
Message-ID: <181186.c1674392870@nixpkgs.nixlore.dev>
In-Reply-To: <181186@nixpkgs.nixlore.dev>
References: <181186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181186#issuecomment-1674392870
X-GitHub-Login: theshatterstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@compguy284 Thank you so much for that! It means that se now have both an X11 and Wayland session and they both work! The problem is that for some reason, I still get the old "none+qtile" X11 session which doesn't work, alongside the regular "Qtile" X11 session which works. Do you know why that is? Is there a way to get rid of this "ghost session"? Thanks.

Edit: Forget the ghost session, I'm having a more serious issue. When trying to launch Qtile Wayland on a cold boot, the system sends me to a tty. But when I try logging in to Qtile Wayland after I've entered another session e.g. AwesomeWM and exited it, then Qtile Wayland launches and works perfectly.
