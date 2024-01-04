From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: resolve mdns over only over ipv4
Date: Thu, 04 Jan 2024 00:02:44 +0000
Message-ID: <258424.c1876130784@nixpkgs.nixlore.dev>
In-Reply-To: <258424@nixpkgs.nixlore.dev>
References: <258424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258424#issuecomment-1876130784
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason why this influences only `mdns*_minimal` and not `mdns*`? If not, I'll send a PR to change that. For my printer to work correctly, I need to also change `mdns` to `mdns4`. This would be consistent with the [upstream example](https://github.com/avahi/nss-mdns#activation). See https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-1876124491 for details.
