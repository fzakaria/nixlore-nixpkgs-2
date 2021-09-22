From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Underscores in `networking.hostName` leads to `nixos-rebuild switch` breaking X11 session
Date: Wed, 22 Sep 2021 18:10:03 +0000
Message-ID: <138962.c925164424@nixpkgs.nixlore.dev>
In-Reply-To: <138962@nixpkgs.nixlore.dev>
References: <138962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138962#issuecomment-925164424
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Enzime's suggestion to print a warning when building NixOS configuration with underscore in `networking.hostName`? _I've also once hit the issue and spent half a day figuring out what's going on._
