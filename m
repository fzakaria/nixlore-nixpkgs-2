From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeezer: init at 2.5.4
Date: Mon, 27 Jul 2020 11:37:53 +0000
Message-ID: <93816.c664344982@nixpkgs.nixlore.dev>
In-Reply-To: <93816@nixpkgs.nixlore.dev>
References: <93816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93816#issuecomment-664344982
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this PR needs either:

- help in figuring out how to build the VST2 version without legal problems, or
- wait, until the upstream repo includes a VST3 version of it that we can distribute.

Meanwhile, this package definition is working (I'm using it in a personal overlay) and you can use this if you want to add squeezer to your VST collection on NixOS, by creating an overlay and adding it manually.
