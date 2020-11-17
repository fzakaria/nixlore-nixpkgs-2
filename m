From: "basile-henry" <basile-henry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reproducible setuptools
Date: Tue, 17 Nov 2020 09:58:03 +0000
Message-ID: <104009.c728820265@nixpkgs.nixlore.dev>
In-Reply-To: <104009@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009#issuecomment-728820265
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns I think you might need to run `nix-build -A pythonPackages.setuptools.src --check`. Otherwise it might get that from the cache (I think). It was the derivation that makes up `setuptools`'s `src` that was previously not reproducible, not `setuptools` itself (I should have specified that better in the PR description :sweat_smile: ).
