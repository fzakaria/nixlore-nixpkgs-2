From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.19.1-0 -> 1.19.2-0
Date: Sat, 29 Apr 2023 05:57:52 +0000
Message-ID: <228823.r1406885038@nixpkgs.nixlore.dev>
In-Reply-To: <228823@nixpkgs.nixlore.dev>
References: <228823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228823#pullrequestreview-1406885038
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!
Been asleep when they released it :sweat_smile:

Built `forgejo` and `forgejo.tests` on `x86_64-linux` and made sure it looks and works nicely using in a [nixos-shell](https://github.com/Mic92/nixos-shell).

That `npmDepsHash` hasn't changed, because the `package-lock.json` hasn't changed either. Cool :)

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- forgejo
- forgejo.data

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
