From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3: how do I enable UART and GPIO access?
Date: Wed, 06 Jan 2021 03:04:45 +0000
Message-ID: <100620.c755046177@nixpkgs.nixlore.dev>
In-Reply-To: <100620@nixpkgs.nixlore.dev>
References: <100620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100620#issuecomment-755046177
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For GPIO, see if the commands from `libgpiod` work. Those use the new character device ABI (`/dev/gpiochip0`), which is the preferred way to do such things these days. If you can find a library for your language that uses that ABI, that would be best.
