From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 07 Jan 2021 22:41:46 +0000
Message-ID: <102547.c756431738@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-756431738
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipewire 0.3.19 was recently released. The bad news is that the configuration format changed, which will require some packaging changes. The good news is that mSBC (improved microphone quality) is working wonderfully if you're on kernel 5.10.X for X >= 18 or 5.11.Y for Y >= 1. If you need support on the 5.8/5.9 series, there's a patch you can apply (see previous version of this message). If you're on 5.4, you might be out of luck.
