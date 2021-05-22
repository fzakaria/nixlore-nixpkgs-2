From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 22 May 2021 09:54:40 +0000
Message-ID: <102547.c846384465@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-846384465
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The volume icon is provided by a separate application, such as kmix or plasma-pa (default) however the plasma module currently does not install either of those when pulseaudio is disabled. Installing and launching one of them manually restores the volume icon. There was a mention of this in a plasma-related issue somewhere, can't remember which issue though.
