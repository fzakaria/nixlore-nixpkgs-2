From: "jonas-schievink" <jonas-schievink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberrypi-eeprom requires vcgencmd in PATH
Date: Sun, 21 Feb 2021 00:56:43 +0000
Message-ID: <113851.c782773876@nixpkgs.nixlore.dev>
In-Reply-To: <113851@nixpkgs.nixlore.dev>
References: <113851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113851#issuecomment-782773876
X-GitHub-Login: jonas-schievink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, a simple workaround is to also install `libraspberrypi`, which contains the `vcgencmd` program
