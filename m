From: "badcold" <badcold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission: transmission-remote --move gives "Read-only file system" error
Date: Wed, 24 Aug 2022 07:47:49 +0000
Message-ID: <188059.c1225327426@nixpkgs.nixlore.dev>
In-Reply-To: <188059@nixpkgs.nixlore.dev>
References: <188059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188059#issuecomment-1225327426
X-GitHub-Login: badcold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed that works, thanks! 
I was afraid it would conflict with the BindPaths defined in transmission.nix but I'm still able to use downoad-dir and incomplete-dir as before.
