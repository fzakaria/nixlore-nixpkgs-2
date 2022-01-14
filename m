From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop crashes when using command-line switches to enable wayland
Date: Fri, 14 Jan 2022 22:55:12 +0000
Message-ID: <155050.c1013527930@nixpkgs.nixlore.dev>
In-Reply-To: <155050@nixpkgs.nixlore.dev>
References: <155050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155050#issuecomment-1013527930
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, interesting, I only noticed this issue starting with 2.27.1 (occasionally) and with 2.28.0 it crashes persistently on my system. I therefore blocked the updates for now but apparently that was already too late then: https://github.com/NixOS/nixpkgs/pull/154003

2.27.0 was running on my system without XWayland but it might need multiple attempts (it's possible that it might've crashed once during startup but then it worked three times in a row or so - I'm not sure anymore) or it depends on some other factors.

Unfortunately it might be a bigger issue coming from Chromium's Ozone/Wayland. It doesn't sound promising that it also affects other distros. I should have time tomorrow to take a closer look. Thanks for your report and the link.
