From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcb2gcode: init at 2.1.0
Date: Mon, 02 Nov 2020 09:40:41 +0000
Message-ID: <101976.c720357722@nixpkgs.nixlore.dev>
In-Reply-To: <101976@nixpkgs.nixlore.dev>
References: <101976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101976#issuecomment-720357722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened ``/nix/store/r8b9z1s0di4c8qnhwrpcir7p7rm7s4x7-autoconf-2.69/share/autoconf/Autom4te/General.pm +307`` locally:

![image](https://user-images.githubusercontent.com/7258858/97852740-6e6bf200-1cf7-11eb-8da5-81ca36f80d84.png)

and the error message might be miss leading. It could be that it tries to access ``/tmp`` which is disabled in sandbox mode I believe. I think setting $TMPDIR correct could solve the issue. Or it is the `` ` `` but then I ask myself how any perl code works.

Lastly it might also be a quirk with my machines I did not discover yet.
