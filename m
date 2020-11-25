From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: explicitly enable RAS
Date: Wed, 25 Nov 2020 12:05:59 +0000
Message-ID: <104760.c733667035@nixpkgs.nixlore.dev>
In-Reply-To: <104760@nixpkgs.nixlore.dev>
References: <104760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104760#issuecomment-733667035
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a sidenote, this should probably be backported to 20.09 if EDAC's missing there as well. Not supporting reporting of low level hardware errors is a bit unfortunate.

Edit: Hmm, this doesn't build, thought I checked it yesterday...
Edit2: EDAC_GHES is missing some dependencies, advice in the Kconfig is `In doubt, say 'Y'`, so shall I add these?
