From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Wed, 07 Jul 2021 19:33:52 +0000
Message-ID: <102547.c875875942@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-875875942
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.3.31 is now merged (although it hasn't made it into the release channels quite yet)! Bluetooth users should find better compatibility with flaky devices thanks to the added device db. To override the defaults of the db you can write extra rules to the bluez-monitor config. Also note that the `bluez5.reconnect-profiles` property has been renamed to `bluez5.auto-connect` in the bluez-monitor rules.

Another new feature particularly relevant to anyone working with professional audio gear is support for Roc, a framework similar to AES67 and Dante. This is unfortunately not supported on NixOS since the toolkit is not packaged yet. If you have an interest in this, chime in on #129567 .
