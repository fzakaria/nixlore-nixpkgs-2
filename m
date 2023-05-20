From: "mxxntype" <mxxntype@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users defined in users.users are unavailable on boot
Date: Sat, 20 May 2023 15:24:37 +0000
Message-ID: <231288.c1555935207@nixpkgs.nixlore.dev>
In-Reply-To: <231288@nixpkgs.nixlore.dev>
References: <231288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231288#issuecomment-1555935207
X-GitHub-Login: mxxntype
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I came back to tinkering with my setup, and this whole thing seems to have solved itself. I ran `nix flake update` and `nixos-rebuild switch --upgrade`, rebooted and was able to log in as `astrumaureus` with no problems. Rebuilt & rebooted a few more times for good measure, everything works as expected. Closing, I guess...
