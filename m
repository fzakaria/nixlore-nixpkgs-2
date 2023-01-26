From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add flashrom to fwupd in order to support StarBook Mk V
Date: Thu, 26 Jan 2023 15:43:30 +0000
Message-ID: <153238.c1405204074@nixpkgs.nixlore.dev>
In-Reply-To: <153238@nixpkgs.nixlore.dev>
References: <153238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153238#issuecomment-1405204074
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, to get it to be found, I generated the pkg-config file via a script in `fixupPhase` of the `flashrom` package.

Converting to Meson seems like a better solution than that, though.

+1 for a PR

(By the way, if you have a StarBook and just want to get Coreboot updated in the meantime, you can do it using a live USB from any of the major Linux distributions.)
