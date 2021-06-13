From: "jpas" <jpas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop cannot open links in the browser
Date: Sun, 13 Jun 2021 19:25:49 +0000
Message-ID: <124901.c860258616@nixpkgs.nixlore.dev>
In-Reply-To: <124901@nixpkgs.nixlore.dev>
References: <124901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124901#issuecomment-860258616
X-GitHub-Login: jpas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andresilva 
> Isn't this fix specific to Firefox on Wayland?

Yes it is specific to Wayland, but it will also fix other GDK interactions such as the file chooser running in xwayland instead of wayland as a side product.

> As detailed in previous comments the problem happens with any browser and on X11 as well.

You're right, there's probably a different underlying problem on X11. Which desktop environment or window manager are you using with X11? I'm willing to try and reproduce it.
