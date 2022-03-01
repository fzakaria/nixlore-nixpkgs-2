From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashing on launch
Date: Tue, 01 Mar 2022 16:36:06 +0000
Message-ID: <161944.c1055631733@nixpkgs.nixlore.dev>
In-Reply-To: <161944@nixpkgs.nixlore.dev>
References: <161944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161944#issuecomment-1055631733
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this package not a dependency for Steam then?

because graphics are a part of your system, nix can only handle software dependencies, not hardware.
