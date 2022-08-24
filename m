From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Wed, 24 Aug 2022 15:56:50 +0000
Message-ID: <181171.c1225917905@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#issuecomment-1225917905
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jtrees You do not want to override `xdg-utils` in an overlay, I think what you want is to add your modified `xdg-utils` to `systemPackages` and that will override the Chrome `PATH` at runtime.

Ah, that makes sense! I'll try it. Thanks.
