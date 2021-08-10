From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.node-gyp: local nodejs header files
Date: Tue, 10 Aug 2021 15:23:06 +0000
Message-ID: <133319.c896120959@nixpkgs.nixlore.dev>
In-Reply-To: <133319@nixpkgs.nixlore.dev>
References: <133319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133319#issuecomment-896120959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why no rebuild was triggered. Probably missing a recurseInto somewhere. Checked manually and the wrapper is build correct.
