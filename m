From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05]: Updates to cargo-deny
Date: Tue, 15 Aug 2023 13:09:13 +0000
Message-ID: <249045.c1678911203@nixpkgs.nixlore.dev>
In-Reply-To: <249045@nixpkgs.nixlore.dev>
References: <249045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249045#issuecomment-1678911203
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a patch release and theoretically shouldn't have any breaking changes, but in practice it still ends up breaking things either because of fixing unsoundness, changes to the nightly feature set, or new bugs being introduced. So the usual practice is to not update rust in stable branches. If you really want cargo-deny 0.14.1 in 23.05, consider patching it so it does compile with rust 1.69.0.
