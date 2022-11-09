From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: misc module changes
Date: Wed, 09 Nov 2022 09:34:36 +0000
Message-ID: <200319.c1308470585@nixpkgs.nixlore.dev>
In-Reply-To: <200319@nixpkgs.nixlore.dev>
References: <200319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200319#issuecomment-1308470585
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 thanks for that PR. Would it work the same by removing the `sed` logic and having `/var/lib/${redisName name}/redis.conf` just contain an `include /run/${redisName name}/nixos.conf` which will then include `redisConfStore` and `requirepass` if needed?
