From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Fri, 10 May 2024 15:32:43 +0000
Message-ID: <199024.c2104814426@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2104814426
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does nouveau automatically and completely disable the dGPU when you are not using external outputs? I, too, only need the dGPU for external outputs, and I would gladly ditch the proprietary driver, but the last time I tried this, the dGPU remained turned on. The proprietary driver will turn it off completely, to the point that even the `sensors` command will no longer be able to read the temperature.

Moreover, what is the power consumption when an external monitor is plugged in? With the proprietary driver, I can work for hours without one, but the moment you plug in a monitor, battery life goes *way* down. If nouveau has larger power consumption than the proprietary driver when driving external outputs, I don't think I can use it.
