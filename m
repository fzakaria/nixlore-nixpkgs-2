From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] openrgb: fix location & amd i2c
Date: Thu, 04 May 2023 13:14:09 +0000
Message-ID: <229891.c1534761484@nixpkgs.nixlore.dev>
In-Reply-To: <229891@nixpkgs.nixlore.dev>
References: <229891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229891#issuecomment-1534761484
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amended commit to remove tmpfile rule, and move the location down one to /var/lib/ as OpenRGB will handle making its own directory, there is a possibility for a `.config` to be made there but I wasn't able to make it happen.

logs are saved with the config as I'm not sure its possible to cleanly separate the two without a patch to OpenRGB itself
