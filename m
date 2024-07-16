From: "wxyangf" <wxyangf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qFlipper can't connect to the device
Date: Tue, 16 Jul 2024 23:52:02 +0000
Message-ID: <221144.c2232020019@nixpkgs.nixlore.dev>
In-Reply-To: <221144@nixpkgs.nixlore.dev>
References: <221144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221144#issuecomment-2232020019
X-GitHub-Login: wxyangf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note for people who install qFlipper via home manager, the udev rules will not be added automatically. You must set hardware.flipperzero.enable = true on a system level. (You should also add your user to dialout too)
