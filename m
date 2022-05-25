From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activate-linux: init at unstable-2022-05-22
Date: Wed, 25 May 2022 10:19:34 +0000
Message-ID: <173391.c1137062650@nixpkgs.nixlore.dev>
In-Reply-To: <173391@nixpkgs.nixlore.dev>
References: <173391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173391#issuecomment-1137062650
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to have a NixOS option

`programs.activate-linux.enable = true;`

that enables a service that runs this program with the desktop.

On windows, you can get rid of the text by killing the explorer, so to have an authentic experience i think it should be possible to manually kill the program, but it should get startet again on reboots. So it could be used to prank someone.

The systemd service definition can get upstreamed.
