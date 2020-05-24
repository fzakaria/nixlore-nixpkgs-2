From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.x11.videoDrivers: Don't include vmware driver on non-x86 platforms
Date: Sun, 24 May 2020 14:26:33 +0000
Message-ID: <88718.c633239105@nixpkgs.nixlore.dev>
In-Reply-To: <88718@nixpkgs.nixlore.dev>
References: <88718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88718#issuecomment-633239105
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opted to simply remove `vmware` from the default drivers, there is a vmware guest module that sets this driver and it doesn't make sense to have it in the defaults list.
