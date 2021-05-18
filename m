From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 19:25:03 +0000
Message-ID: <123557.c843470284@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-843470284
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is too early to add it to supportedSystems today. I think instead we should have it be its own jobset and potentially its own channel until it has some time to simmer, and get full support in to ofborg. My concerns here are:

* [ ] I'd like to get some day to day experience with it blocking a channel that isn't the primary channel, before we go making a major commitment to the tier.
* [ ] ensure we have sufficient hardware for it in hydra
* [ ] extend our ofborg support to also evaluate aarch64-darwin deeply (this might require some tuning on ofborg)
* [ ] if possible, acquire hardware to build aarch64-darwin in ofborg as well
