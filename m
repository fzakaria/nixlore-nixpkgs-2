From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Tue, 13 Dec 2022 03:16:15 +0000
Message-ID: <193757.c1347688892@nixpkgs.nixlore.dev>
In-Reply-To: <193757@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#issuecomment-1347688892
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. Let's get back into this...

If ultimately we decide that we want to make our `openssh` module capable of defining entire `sshd_config` files via `nix` attribute sets how can we accomplish this?

One idea might be use `removeAttrs` to pull out all the attributes which require special handling and write custom code got each of them. What do you think?
