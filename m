From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lem
Date: Sun, 27 Aug 2023 00:23:54 +0000
Message-ID: <250777.c1694530895@nixpkgs.nixlore.dev>
In-Reply-To: <250777@nixpkgs.nixlore.dev>
References: <250777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250777#issuecomment-1694530895
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was some work to make lem work on different CL implementations (https://lem-project.github.io/lem-page/development/implementations-details/, https://github.com/lem-project/lem/pull/686), although SBCL is the main supported one.
Having lem be buildable on different implementations in nixos is nice, although not too big of a deal since I assume most people would run it with SBCL anyway.
