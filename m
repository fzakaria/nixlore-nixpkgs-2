From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Sat, 09 Jan 2021 16:32:40 +0000
Message-ID: <101445.c757331542@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-757331542
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man 

> Have you got multiple certs configured with the same account on either host?

No, on this server I'm working with only 1 domain and no subdomain. I then use the cert for this domain for multiple NixOS services (e.g. `nginx`, `prosody`, and now looking into configuring `matrix-synapse`).

> At this point, I feel the best investment of my time is to go to upstream on this issue and ask them about it

That sounds like a good idea.

> but it's difficult when I cannot reproduce this in any of my own setups.

If it would be helpful, we can inspect the state of my server(s) together in a screenshare. Ping me as `nh2` on `#nixos` on IRC (e.g. I'm available right now). Note that I cannot properly "reproduce" though (applying @Ma27's fix makes the error go away permanently), but if there's more `lego` state we could inspect, I can offer that.
