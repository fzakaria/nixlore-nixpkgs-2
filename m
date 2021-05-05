From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: 0.1.11 -> 0.2.3
Date: Wed, 05 May 2021 07:26:33 +0000
Message-ID: <121630.c832474034@nixpkgs.nixlore.dev>
In-Reply-To: <121630@nixpkgs.nixlore.dev>
References: <121630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121630#issuecomment-832474034
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn after discussing with the upstream devs on element, it seems as though your issue is unrelated to the nix package and should be fixed by this pr: https://github.com/radicle-dev/radicle-upstream/pull/1854.

Since this seems to be rather an issue with how the app handles loading failed projects, rather than any issue with the nix package I don't think it should block merging of this PR.
