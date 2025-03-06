From: "joyfulcat" <joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waterfox
Date: Thu, 06 Mar 2025 15:26:05 +0000
Message-ID: <188883.c2704172533@nixpkgs.nixlore.dev>
In-Reply-To: <188883@nixpkgs.nixlore.dev>
References: <188883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188883#issuecomment-2704172533
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I sincerely don't understand why waterfox is not included, especially now with changes to Firefox TOS.
> > For people looking for a workaround, with waterfox being available on flathub as a flatpak, it can simply be ran via a shell or directly implemented inside your config with something like [nix-flatpak](https://github.com/gmodena/nix-flatpak).
> 
> unfortunately waterfox flatpak is not endorsed nor mantained by waterfox team, that is a bummer for me since i prefer to use author packaged software or nix wrappers only due to security concerns

My bad, that is something to note indeed, I have not realized it's not official, especially with it being directly recommended inside the [official waterfox docs](https://www.waterfox.net/support/install-waterfox-linux/).

![Image](https://github.com/user-attachments/assets/8cf49224-a183-47e4-bc1b-78b2ed5ef771)

For me personally it's good enough, considering you can always inspect the flathub package implementation (https://github.com/flathub/net.waterfox.waterfox) yourself, checksum and everything since it pulls the official tarball, but everybody due diligence is different. 

Thanks for clarifying!
