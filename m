From: "GammaScorpii" <GammaScorpii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: speedify
Date: Tue, 10 Jun 2025 22:39:05 +0000
Message-ID: <229933.c2960736230@nixpkgs.nixlore.dev>
In-Reply-To: <229933@nixpkgs.nixlore.dev>
References: <229933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229933#issuecomment-2960736230
X-GitHub-Login: GammaScorpii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Wonder if something like setting up IP routes after it goes up is needed?

I found setting up wireguard on nix a bit annoying, and I had to set it up with a wrapper script for it to work the way I wanted. For me wireguard with allowed ips ends up blocking the endpoint IP, and I have to set up an IP route beforehand to make that IP go through my eth interface.
