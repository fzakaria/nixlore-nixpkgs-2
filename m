From: "PhilTaken" <PhilTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: innernet (open-source, Rust, tailscale-alternative)
Date: Mon, 21 Mar 2022 16:12:40 +0000
Message-ID: <118005.c1074096500@nixpkgs.nixlore.dev>
In-Reply-To: <118005@nixpkgs.nixlore.dev>
References: <118005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118005#issuecomment-1074096500
X-GitHub-Login: PhilTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @PhilTaken @johnae, any update on a PR?

Sorry, I abandoned my efforts in favor of just setting it up with `networking.wireguard`. Every host needs to explicitly know every other node in the network to reach it but that was less of an issue with a declarative peers list that is being passed to every node at build-time than I thought when I pursued innernet as a nixos module initially.
