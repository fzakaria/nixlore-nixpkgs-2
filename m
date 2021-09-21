From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 21 Sep 2021 12:11:32 +0000
Message-ID: <102547.c923922774@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-923922774
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mightyiam post the pipewire parts of your configuration.nix and/or try commenting out everything except the enable option.

Protocol error happened previously if certain modules weren't loaded in the config or were loaded in the wrong order. Beyond that, that node number is very suspicious, and I'd check with pw-dump that the stuff the daemon is aware of looks like it should.
