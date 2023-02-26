From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Sun, 26 Feb 2023 12:08:03 +0000
Message-ID: <207552.c1445344964@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1445344964
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`modesetting` is a generic driver that uses device independent kernel APIs. It's much more actively maintained, and those APIs are also used by all Wayland compositors, Android and pretty much everyone else. The "X11 driver" model is effectively dead, and all the remaining drivers are on life support.
