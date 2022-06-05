From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Sun, 05 Jun 2022 23:09:38 +0000
Message-ID: <167319.c1146900455@nixpkgs.nixlore.dev>
In-Reply-To: <167319@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#issuecomment-1146900455
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added support for a location prefix. This should now be a -- I think -- cleaner version of #110270, with the order of options in the configuration file, fastcgiParams, and git clone support.

I moved the options to `services.nginx.virtualHost.….cgit`, this allows one to run cgit on multiple vhosts.
