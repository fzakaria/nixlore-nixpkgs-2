From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Wed, 01 Feb 2023 20:31:59 +0000
Message-ID: <214011.c1412684801@nixpkgs.nixlore.dev>
In-Reply-To: <214011@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#issuecomment-1412684801
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's less objectionable enabling python support by default if you move all the python-related files to a separate `python` output.

It's also often useful to add a reference to a `python3`-overridden variant of it in `python-packages.nix` so that it's available to any python version rather than just the global default `python3`.
