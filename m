From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Plover plugins
Date: Mon, 11 May 2026 03:46:38 +0000
Message-ID: <89341.c4417460042@nixpkgs.nixlore.dev>
In-Reply-To: <89341@nixpkgs.nixlore.dev>
References: <89341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89341#issuecomment-4417460042
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3.withPackages (ps: with ps; [ plover plover-lapwing-aio ])` is already working.

The proposed installation-friendly wrapper constructed with `plover.withPlugins` (PR #518828) works, but it is suffering from `python-overridden.pkgs.python` forgetting the overriding carried by `python-overridden` (issue #518916).
