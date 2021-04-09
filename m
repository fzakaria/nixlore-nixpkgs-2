From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tailscale: add openresolv to path
Date: Fri, 09 Apr 2021 09:37:59 +0000
Message-ID: <118742.c816558387@nixpkgs.nixlore.dev>
In-Reply-To: <118742@nixpkgs.nixlore.dev>
References: <118742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118742#issuecomment-816558387
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this was not such a good idea to add by default. Having both `openresolv` and `NetworkManager` manage your network at the same time causes issues. For example, I am always connected with tailscale, but also connect sometimes to a work VPN. The latter broke now openresolv is used by tailscale.
