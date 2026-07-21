From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 21 Jul 2026 20:24:23 +0000
Message-ID: <122608.c5038692649@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-5038692649
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But that also relies on the initial order being `'main', 'rest'` from the order the dict is constructed in subcomponent.py, and that `over` doesn't change the iteration order of a dict -- while there's not really any documentation on any of it now to explicitly guarantee anything, that seems a bit like relying on implementation details.

i tried to address through https://github.com/NixOS/nixpkgs/pull/544325, because i ran into the same problem
