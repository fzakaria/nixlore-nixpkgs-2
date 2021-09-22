From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Underscores in `networking.hostName` leads to `nixos-rebuild switch` breaking X11 session
Date: Wed, 22 Sep 2021 15:44:06 +0000
Message-ID: <138962.c925052376@nixpkgs.nixlore.dev>
In-Reply-To: <138962@nixpkgs.nixlore.dev>
References: <138962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138962#issuecomment-925052376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using underscore is generally a risk, as (historically) it's **not** allowed in hostnames.  https://en.wikipedia.org/wiki/Hostname#Syntax
