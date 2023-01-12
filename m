From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poetry: don't use poetry2nix
Date: Thu, 12 Jan 2023 03:39:33 +0000
Message-ID: <209534.c1379771330@nixpkgs.nixlore.dev>
In-Reply-To: <209534@nixpkgs.nixlore.dev>
References: <209534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209534#issuecomment-1379771330
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested poetry after removing `$out/nix-support/propagated-build-inputs` and it seems like symlinking poetry-core, as was done previously, isn't necessary. Can you check?

That works.
Additionally a new version of Poetry was released yesterday. You might want to squeeze in the version bump in this PR too.
