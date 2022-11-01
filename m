From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 build of NixOS appears to be broken (boots to console and then black screen; green LED flashes twice intermittently)
Date: Tue, 01 Nov 2022 18:18:59 +0000
Message-ID: <191095.c1298928508@nixpkgs.nixlore.dev>
In-Reply-To: <191095@nixpkgs.nixlore.dev>
References: <191095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191095#issuecomment-1298928508
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only had to change the password to the nixos user and then I could ssh to the pi via Ethernet . So I'm wondering maybe we can put a default password for the image to allow ssh to work without HDMI needs or TTY? This anyhow will change once applying of the real configuration . Just a thought ...
