From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Sun, 29 Aug 2021 16:19:17 +0000
Message-ID: <135284.c907820185@nixpkgs.nixlore.dev>
In-Reply-To: <135284@nixpkgs.nixlore.dev>
References: <135284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284#issuecomment-907820185
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're not actually running the software..

That's because it's not a service, but a GUI program the user has to start themselves. The module only exists because the user has to be added to a special group and `uinput` has to be enabled for the stylus to work. (As described here: https://github.com/H-M-H/Weylus#linux)

Thanks for the feedback! I don't think that there are more options that are missing.
There is a config file, but it's expected to be in the users home directory so there's only so much nix can do.
