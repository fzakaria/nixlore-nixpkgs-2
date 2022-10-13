From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 13 Oct 2022 11:22:44 +0000
Message-ID: <102547.c1277452421@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1277452421
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not at all compatible. Wireplumber is currently configured with Lua scripts, which you can do yourself with `environment.etc`, and upstream plans to move to a more declarative system in the future, at which point we'll probably add a proper NixOS module for this.
