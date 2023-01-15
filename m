From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `services.tailscale.useRoutingFeatures = "server"` usually doesn't work
Date: Sun, 15 Jan 2023 16:58:02 +0000
Message-ID: <209119.c1383199965@nixpkgs.nixlore.dev>
In-Reply-To: <209119@nixpkgs.nixlore.dev>
References: <209119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209119#issuecomment-1383199965
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, while I'm here, and since this option is so new ... Why did we decide to implement this with a single option of string type? Wouldn't two bools make more sense (one for client features, and one for server)?
> 
> That way, you could set e.g. `services.tailscale.useRoutingFeatures.server = true` in one module and `services.tailscale.useRoutingFeatures.client = true` in another module, and everything would just work. As it is, setting the option to `"server"` in one module and `"client"` in another is an error.

Good point, if you are interested into making the change, feel free to submit a PR!
