From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 3.2.0 -> 3.3.2
Date: Fri, 21 Jul 2023 09:15:49 +0000
Message-ID: <241793.r1540790271@nixpkgs.nixlore.dev>
In-Reply-To: <241793@nixpkgs.nixlore.dev>
References: <241793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241793#pullrequestreview-1540790271
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fun fact, r-ryantm is not updating this package because it found the string "gnome" in the derivation ([logs](https://r.ryantm.com/log/protonmail-bridge/2023-07-17.log)). Likely from the longDescription line "To work, **gnome**-keyring service must be enabled."

Considering that this isn't even true (protonmail-bridge supports using `pass` instead, for example), maybe it should be removed?

Also, tested working on my account.

Result of `nixpkgs-review pr 241793` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- protonmail-bridge

Reviewed-by: nevivurn <nevivurn@users.noreply.github.com>
