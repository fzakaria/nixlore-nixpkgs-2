From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add reload support
Date: Sat, 18 Dec 2021 15:47:04 +0000
Message-ID: <151192.r835783212@nixpkgs.nixlore.dev>
In-Reply-To: <151192@nixpkgs.nixlore.dev>
References: <151192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151192#pullrequestreview-835783212
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not a `wireguard` user and from glancing over the code it wasn't immediately obvious to me if the usual security implications of `reloadIfChanged` apply here. If the usual security implications associated with `reloadIfChanged` do apply here, which I assume they do, can you please come up with a way to educate users (add a note to the module description somewhere, add release notes mentioning the change, other?) please? If there are no security implications can you please add a comment above `reloadIfChanged` briefly explaining why not?

Thanks!
