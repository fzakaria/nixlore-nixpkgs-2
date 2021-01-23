From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 23 Jan 2021 18:30:25 +0000
Message-ID: <110615.r574866463@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#pullrequestreview-574866463
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's still missing the `*-monitor` files, though overriding specific array values are a problem, though it can be mitigated by overrides if it is based on the order of the elements in the array.

Not quite sure about if the attribute sets are valid for the configuration, I only used a literal translation `"bluez5.msbc-support"`.
