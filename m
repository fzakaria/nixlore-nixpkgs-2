From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.flask_migrate fails build/test: Error: No such template 'custom_template'
Date: Sat, 18 Sep 2021 08:43:49 +0000
Message-ID: <138330.c922242340@nixpkgs.nixlore.dev>
In-Reply-To: <138330@nixpkgs.nixlore.dev>
References: <138330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138330#issuecomment-922242340
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to 6ec7b884bd0e3759dd93ee4bbed5e43a392c9cf7 "python3Packages.Flask-Migrate: 3.0.1 -> 3.1.0".

Reverting locally fixes test. Was part of https://github.com/NixOS/nixpkgs/pull/135832.

Adding @mweinelt
