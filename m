From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: expose manualPages as a hidden option
Date: Mon, 06 Sep 2021 17:51:42 +0000
Message-ID: <136915.c913791046@nixpkgs.nixlore.dev>
In-Reply-To: <136915@nixpkgs.nixlore.dev>
References: <136915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136915#issuecomment-913791046
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you plan on saving rebuilds? AFAIK, the only way to avoid building the whole cache everytime `environment.systemPackages` changes would be generating per-derivation caches and combining them somehow (similarly to how it's done for fish tab completions). I don't think it's possible to combine these caches, though.
