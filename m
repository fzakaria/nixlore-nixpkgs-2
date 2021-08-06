From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver` naming is confusing
Date: Fri, 06 Aug 2021 18:33:24 +0000
Message-ID: <94799.c894444618@nixpkgs.nixlore.dev>
In-Reply-To: <94799@nixpkgs.nixlore.dev>
References: <94799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94799#issuecomment-894444618
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to use GDM Wayland, you have to enable this option, which also installs programs like xterm. I just ran across this when trying to remove xterm from my GNOME Wayland machines. It definitely seems like there's some room for improvement in what's installed for a pure Wayland machine.

Is xterm even a requirement on X11, for that matter? https://github.com/NixOS/nixpkgs/commit/b7b1f5d1ccdda107a4502c9b9453aee95e36b755
