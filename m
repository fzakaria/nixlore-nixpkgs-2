From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package antora-xref-validator
Date: Wed, 17 Feb 2021 16:07:06 +0000
Message-ID: <113392.c780664007@nixpkgs.nixlore.dev>
In-Reply-To: <113392@nixpkgs.nixlore.dev>
References: <113392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113392#issuecomment-780664007
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See Dan's [response](https://gitlab.com/antora/xref-validator/-/issues/10#note_511269725). It doesn't seem like we can fix the problem encountered with node2nix in the upstream `package.json`.

I won't pursue this for the foreseeable future, but I'll leave the issue open for anyone who's interested.
I'll stick with a [custom package](https://github.com/hercules-ci/docs.hercules-ci.com/tree/1595b4abb4a99f4498242a94e0798fa12302da95/antora).
