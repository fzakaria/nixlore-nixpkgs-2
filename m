From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt default network is broken
Date: Wed, 20 Jan 2021 11:30:48 +0000
Message-ID: <110142.c763540786@nixpkgs.nixlore.dev>
In-Reply-To: <110142@nixpkgs.nixlore.dev>
References: <110142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110142#issuecomment-763540786
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d4g Likely fixed by https://github.com/NixOS/nixpkgs/pull/109722. If you are fine with rebuilding libvirt your could use this locally. Alternatively if this is your home computer and you are in a safe network you *could* temporarily set `networking.firewall.enable = false;` to **disable your whole system's firewall** but this is **not recommended**.

Edit: Rebuliding should be really quick (on a decent laptop)
