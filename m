From: "anas-z0" <anas-z0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire doesn't load correct default configuration
Date: Thu, 20 Jun 2024 10:47:51 +0000
Message-ID: <180983.c2180376006@nixpkgs.nixlore.dev>
In-Reply-To: <180983@nixpkgs.nixlore.dev>
References: <180983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180983#issuecomment-2180376006
X-GitHub-Login: anas-z0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello.
I don't have an auto mute device so I can't do much testing on my end but does `sound.enable = true;` help you?
I think it enables services for restoring alsa state from /etc/asound.state
