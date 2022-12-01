From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.6.0 -> 15.6.1
Date: Thu, 01 Dec 2022 04:53:14 +0000
Message-ID: <203868.c1333168768@nixpkgs.nixlore.dev>
In-Reply-To: <203868@nixpkgs.nixlore.dev>
References: <203868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203868#issuecomment-1333168768
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `attr_encrypted` Gem and the dependency listed under `devise-two-factor` does allow the pkg to build.  Not sure why a dependency was added when the version didn't change, or what removing it will affect.
