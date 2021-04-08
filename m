From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 08 Apr 2021 02:19:54 +0000
Message-ID: <102547.c815396956@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-815396956
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it's in master now: #118701
Updated the OP again with up to date config examples.


@viric the bluez module is already included in the `with-pulseaudio` list which gets loaded when pulse emulation is enabled so no need to add it to the default modules.
