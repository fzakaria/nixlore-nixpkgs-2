From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm detects a node version different from the one in the shell
Date: Mon, 21 Aug 2023 15:10:38 +0000
Message-ID: <250427.c1686516681@nixpkgs.nixlore.dev>
In-Reply-To: <250427@nixpkgs.nixlore.dev>
References: <250427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250427#issuecomment-1686516681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodePackages` and `nodePackages_latest` only differ in the Node.js version they use. They aren't updated frequently because doing so is quite a hassle. See also #229475.
