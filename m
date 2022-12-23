From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Fri, 23 Dec 2022 04:33:18 +0000
Message-ID: <181013.c1363606855@nixpkgs.nixlore.dev>
In-Reply-To: <181013@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#issuecomment-1363606855
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a few changes to the module and pushed them [here](https://github.com/NixOS/nixpkgs/commit/718330473c125f40831a5833bdee92e37835384b). Please either add this commit to yours or squash it together.

I did some testing both using the self signed certificates as well as some Let's Encrypt provisioned ones, and then tested this against `go` and `dotnet` applications without any trouble.

The only missing piece is to modify the description of the `enable` option to include either a link to [these](https://github.com/ljanyst/peroxide#user-management) instructions, or the instructions themselves - and resolve merge conflicts!

I'm really hoping `peroxide` will pan out for me because I'm at my wits end with `protonmail`... Both `hydroxide` and `protonmail-bridge` keep breaking for me and don't have great user experience. :face_exhaling: Anywho, I'll sign up to maintain this module with you in hopes that this is a long term solution for me.
