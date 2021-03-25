From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amdgpu: remove
Date: Thu, 25 Mar 2021 20:48:51 +0000
Message-ID: <117519.c807460152@nixpkgs.nixlore.dev>
In-Reply-To: <117519@nixpkgs.nixlore.dev>
References: <117519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117519#issuecomment-807460152
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably there was some reason to introducing this module in <https://github.com/NixOS/nixpkgs/commit/b4821ece01818a4702b332e9bc54b093c50d5d7a> which I don't know. Maybe there is some valid reason for this existing and we can resolve the issue some other way?

Seems to me that removing this module at least *potentially* could break Xorg for some users after upgrading to 21.05.
