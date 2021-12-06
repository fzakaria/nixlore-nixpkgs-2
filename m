From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Mon, 06 Dec 2021 20:54:11 +0000
Message-ID: <148479.c987198974@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-987198974
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> jpotier has amended the commit a few times and I no longer get the same errors with the latest code

Yeah, so I now pull the would-be submodules explicitly and separately from the git pull. Due to caching, I might have forgotten to revert the hash for the Rack source (grmbl) let me have a look again.
