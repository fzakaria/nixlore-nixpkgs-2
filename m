From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Fri, 06 Oct 2023 10:19:08 +0000
Message-ID: <259039.r1661553662@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#pullrequestreview-1661553662
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thinking about it more, I think I like this now. It fixes a real issue, and it isn't obviously broken at least. In case unexpected problems do arise, musl can probably cleanly be swapped for a fixed glibc (and the `UNSECURE_ENVVARS_TUNABLES` part is probably good to stay in any case).

Reviewed-by: alois31 <alois31@users.noreply.github.com>
