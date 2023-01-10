From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs manual: warning: lib.readPathsFromFile is deprecated
Date: Tue, 10 Jan 2023 13:11:08 +0000
Message-ID: <116472.c1377236109@nixpkgs.nixlore.dev>
In-Reply-To: <116472@nixpkgs.nixlore.dev>
References: <116472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116472#issuecomment-1377236109
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warnings were re-introduced by https://github.com/NixOS/nixpkgs/commit/b3792b44c55ce58147055e553cd45f1f04ca3e51 (cc @infinisil).

I don't know if we should just accept this or extend the [libsets](https://github.com/NixOS/nixpkgs/blob/master/doc/doc-support/default.nix#L6) with subsets like `lib.path.subpath`.
