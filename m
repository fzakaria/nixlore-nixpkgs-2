From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PANGO - Some fonts don't work on nixos 22.11
Date: Mon, 12 Jun 2023 06:51:14 +0000
Message-ID: <229585.c1586690517@nixpkgs.nixlore.dev>
In-Reply-To: <229585@nixpkgs.nixlore.dev>
References: <229585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229585#issuecomment-1586690517
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild` isn't meant to touch `~/.cache/*`.  I suspect it could even be confusing.  Improving keying in fontconfig's cache would most likely be a better way for such cases.
