From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.setuptools-rust: cleanup, add pythonImportsCheck
Date: Thu, 04 Mar 2021 12:40:06 +0000
Message-ID: <115009.c790589046@nixpkgs.nixlore.dev>
In-Reply-To: <115009@nixpkgs.nixlore.dev>
References: <115009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115009#issuecomment-790589046
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we somehow make ghc not depend on swtuptools-rust?

It seems that `ghc` depends on `sphinx` for documentation generation, `sphinx` depends on `requests`, which in turn has `cryptography` as a transitive dependency. `cryptography` is now built with `setuptools-rust`.
