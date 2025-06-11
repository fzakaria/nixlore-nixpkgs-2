From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: speedify
Date: Wed, 11 Jun 2025 20:04:29 +0000
Message-ID: <229933.c2964005168@nixpkgs.nixlore.dev>
In-Reply-To: <229933@nixpkgs.nixlore.dev>
References: <229933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229933#issuecomment-2964005168
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three hours more today, and now speedify works in nixos 🥳

Turns out it was nixos’ firewall which was blocking the traffic.

Setting the below option in the service module fixed it.
```
networking.firewall.checkReversePath = "loose";`
```

I opened a PR, let’s see how the review goes.
