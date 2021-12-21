From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add timetagger
Date: Tue, 21 Dec 2021 09:12:32 +0000
Message-ID: <151364.c998602098@nixpkgs.nixlore.dev>
In-Reply-To: <151364@nixpkgs.nixlore.dev>
References: <151364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151364#issuecomment-998602098
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse thanks for your suggestions. Please have a look at https://github.com/NixOS/nixpkgs/pull/151364/commits/1f7534201bf05868c270f1ccccfab45ade4f83d3 where I applied the change with the package default value.

I differed from your suggestion a little bit, most notably the `defaultText` option, where I used interpolation of `cfg.bindAddr` and `cfg.addr`, which I guess is more understandable if the user sees it in the nixos option search (in contrast to the strings `bindAddr` and `port`). What do you think about this part?

---

If you approve I will rebase and squash my fixup (the minor changes), but leave the commit mentioned above as standalone for better traceability.
