From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apipkg` build failure on x86_64-linux as of `e3f7ddd4`
Date: Wed, 14 Jun 2023 21:28:08 +0000
Message-ID: <236949.c1592014147@nixpkgs.nixlore.dev>
In-Reply-To: <236949@nixpkgs.nixlore.dev>
References: <236949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236949#issuecomment-1592014147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That one also builds.

/nix/store/ms8i9w0vqbly4zcan8xgdnmrfw7wfiqr-python3.9-tensorflow-datasets-4.8.2

> ModuleNotFoundError: No module named '_xyz'

Not sure what it would be trying to import here. I don't understand the code from a quick glance.
