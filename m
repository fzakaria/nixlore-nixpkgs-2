From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg-agent user services do not work anymore, making it unusable as a ssh-agent
Date: Thu, 02 Feb 2023 15:17:46 +0000
Message-ID: <213794.c1413910128@nixpkgs.nixlore.dev>
In-Reply-To: <213794@nixpkgs.nixlore.dev>
References: <213794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213794#issuecomment-1413910128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue is about the NixOS module for gnupg with NixOS version 22.11

FYI any updates or fixes will likely not be backported unless they are pretty severe and have a low chance to introduce other breaking changes.

> I agree, daemons and agents should be mainly configured by the distro, but well, the gnupg project does it this way.

I have reached out to upstream about the change that they removed the systemd files and we are exploring the options but we don't have to many because upstream is missing some options we would like.



> NixOS itself having to write config files into the users home directory does not seem right.

We usually don't do this and I think we still have better options here.
