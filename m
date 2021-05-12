From: "bmwalters" <bmwalters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minipro: init at 0.5
Date: Wed, 12 May 2021 00:32:51 +0000
Message-ID: <121766.c839335274@nixpkgs.nixlore.dev>
In-Reply-To: <121766@nixpkgs.nixlore.dev>
References: <121766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121766#issuecomment-839335274
X-GitHub-Login: bmwalters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed #89689 patches out the `date` invocation in the Makefile, but it doesn't look like the date string shows up in the built binary [anymore](https://gitlab.com/DavidGriffith/minipro/-/commit/726cc0d4f51a66b0c56436fedcad4b9a677778e5) anyway. I built twice and got the same binaries + diffoscope was happy.
