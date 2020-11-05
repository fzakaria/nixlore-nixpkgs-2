From: "dmanam" <dmanam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/config/pulseaudio: add support for custom ALSA paths and profiles
Date: Thu, 05 Nov 2020 20:03:34 +0000
Message-ID: <102691.c722613052@nixpkgs.nixlore.dev>
In-Reply-To: <102691@nixpkgs.nixlore.dev>
References: <102691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102691#issuecomment-722613052
X-GitHub-Login: dmanam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although using `XDG_DATA_DIRS` would make more sense, it would also involve more substantial changes to the upstream code, as it currently expects to find everything in one directory. Since the environment variables are likely mostly only going to be used within the systemd service anyways, it seems to me like it would be preferable to go with the low-maintenance option.
