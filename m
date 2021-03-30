From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 30 Mar 2021 22:35:10 +0000
Message-ID: <102547.c810623319@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-810623319
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to version 0.3.24 broke pipewire-pulse for me and I couldn't figure out why. Now that "context.modules" is an array, if you customize its values you have to also add the defaults specified in /etc/pipewire/pipewire-pulse.conf (it might be possible to use override in this case).

[Here's the commit](https://git.coolneng.duckdns.org/coolneng/panacea/commit/3c7c463fee08cff8035459104316cb1ee17368b5) which adapted my configuration to the new version.
