From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 08 Feb 2021 18:05:04 +0000
Message-ID: <102547.c775335537@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-775335537
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the PR, it works great! Many thanks @jansol :) I had to use `properties = { "bluez5.msbc-support" = true; "bluez5.sbc-xq-support" = true; };` instead of `properties.bluez5 = { msbc-support = true; sbc-xq-support = true; }` to enable the Bluetooth flags, though.
