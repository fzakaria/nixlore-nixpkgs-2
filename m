From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lens becomes unresponsive when trying to download logs.
Date: Wed, 19 May 2021 14:40:41 +0000
Message-ID: <123688.c844171033@nixpkgs.nixlore.dev>
In-Reply-To: <123688@nixpkgs.nixlore.dev>
References: <123688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123688#issuecomment-844171033
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I've been hitting the same issue on reboot. It (though I don't know exactly what) creates the extensions folder as root, and then lens can't remove it on startup -- or at least that's as far as I've been able to troubleshoot. I'm still pretty new to nixos.
