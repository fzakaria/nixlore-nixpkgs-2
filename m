From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: package should not set permissions
Date: Wed, 10 Aug 2022 16:15:09 +0000
Message-ID: <147239.c1210939380@nixpkgs.nixlore.dev>
In-Reply-To: <147239@nixpkgs.nixlore.dev>
References: <147239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147239#issuecomment-1210939380
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem is that `system.activationScripts.transmission-daemon` will not work inside a nixos container. I wonder if there's a way around that.
