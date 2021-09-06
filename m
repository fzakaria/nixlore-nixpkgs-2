From: "PhilTaken" <PhilTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: innernet (open-source, Rust, tailscale-alternative)
Date: Mon, 06 Sep 2021 12:07:46 +0000
Message-ID: <118005.c913596880@nixpkgs.nixlore.dev>
In-Reply-To: <118005@nixpkgs.nixlore.dev>
References: <118005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118005#issuecomment-913596880
X-GitHub-Login: PhilTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say that if I wanted to make a fully declarative VPN I wouldn't need innernet, rather I would simply use declarative Wireguard support built right into NixOS. So having CIDRs and peers added by hand looks fine to me as a PR to make the module at least exist.

While your reasoning does make sense, imperative configuration as it currently is, does (in my opinion) not fit the nix standard which is why I didn't submit a PR yet. I personally support @tomberek 's suggestion
