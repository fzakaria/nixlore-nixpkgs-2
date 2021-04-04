From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdf5: make possible to use the v1.10 API
Date: Sun, 04 Apr 2021 13:39:15 +0000
Message-ID: <118454.c813035039@nixpkgs.nixlore.dev>
In-Reply-To: <118454@nixpkgs.nixlore.dev>
References: <118454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118454#issuecomment-813035039
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good vigra is fixed. Pandas could have another cause then, or it is the update itself despite using the old api. To check, it is worthwhile building pandas against the old hdf5.

It tried to revert the upgrade and build pandas and the segfault does not happen. 

I'm trying to see what's wrong with the upgrade.
