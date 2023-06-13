From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 10:30:53 +0000
Message-ID: <234615.rc1227901969@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227451005@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227451005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227901969
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix

It can be but the downside is that it will need to be rebased before merging.
So it is usually fine to just amend the relevant commit and force push – unless you rebase onto a different base, GitHub will show you a clean diff of the changes.
