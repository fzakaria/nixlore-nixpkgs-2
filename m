From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Sun, 09 Aug 2026 13:55:09 +0000
Message-ID: <225601.c5231877701@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-5231877701
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 Could you please do the rebase for the release notes? I'm a bit scared of the process.

I think the only changes needed to migrate to the new module are:
- Moving general i2pd settings under the new `config` attribute.
- Renaming `inTunnels` to `serverTunnels` and `outTunnels` to `clientTunnels`.
- Correcting the option names in accordance with the [i2pd docs](https://docs.i2pd.website/en/latest/user-guide/configuration/#available-options).
