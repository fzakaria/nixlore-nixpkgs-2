From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unifi-poller: add unifi-poller service
Date: Thu, 03 Sep 2020 15:01:46 +0000
Message-ID: <95994.c686553276@nixpkgs.nixlore.dev>
In-Reply-To: <95994@nixpkgs.nixlore.dev>
References: <95994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95994#issuecomment-686553276
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this!

I think I prefer the JSON-based approach in #96830 — it uses existing structured-data mechanisms and is less susceptible to escaping issues than generating shell script, as well as providing integration with the prometheus exporter structure and a test, albeit simple. Does this cover any use cases I may have missed which #96830 doesn't?
