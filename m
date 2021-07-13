From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Tue, 13 Jul 2021 15:51:58 +0000
Message-ID: <103049.c879204401@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-879204401
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens that might be equivalent to the `--disable-gpu` case then (which also works reliably but without hardware acceleration).

For M92+ the situation is currently even worse as the GPU acceleration seems to be broken. I need to use `--use-gl=angle --use-angle=swiftshader` to even launch Chromium or Google Chrome (unfortunately I lack time for a proper investigation but at least there are already some upstream bug reports).
