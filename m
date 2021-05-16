From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: Add `dynamicEndpointRefreshSeconds` option
Date: Sun, 16 May 2021 18:12:42 +0000
Message-ID: <121331.c841854630@nixpkgs.nixlore.dev>
In-Reply-To: <121331@nixpkgs.nixlore.dev>
References: <121331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121331#issuecomment-841854630
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (with a different name), if that would be preferred, e.g. `wireguard-${interfaceName}-peer-${unitName}-refresh`

I have implemented this with the last force-push; the service is now suffixed `-refresh` if it's a `simple`.
