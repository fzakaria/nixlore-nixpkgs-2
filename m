From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid: unable to destroy snapshots
Date: Sat, 25 Feb 2023 06:18:17 +0000
Message-ID: <216614.c1445008548@nixpkgs.nixlore.dev>
In-Reply-To: <216614@nixpkgs.nixlore.dev>
References: <216614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216614#issuecomment-1445008548
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the minimum permissions I need to set are,
- `mount`
- `hold`
- `send`
- `snapshot`
- `destroy`

For both `localSourceAllow` and `localTargetAllow`.  Even though I am sending raw compressed and encrypted datasets, I don't seem to need either `change-key` or `compression`.

I want to hear from the maintainer of this NixOS module before submitting a PR for any changes to the defaults.
