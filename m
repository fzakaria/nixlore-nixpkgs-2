From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm: TODO: Update maintainers and add an update script
Date: Fri, 16 Oct 2020 16:33:32 +0000
Message-ID: <100725.c710186498@nixpkgs.nixlore.dev>
In-Reply-To: <100725@nixpkgs.nixlore.dev>
References: <100725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100725#issuecomment-710186498
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Becoming maintainer might make sense. I wanted to take a look at packaging llvm using the monorepo, since this is is default now and should be less error-prone regarding cmake-flags.

Regarding the hash updates: I think if you can get something to work easily it would be nice, but all major updates required some kind of manual intervention, so the script above should be sufficient in most cases.
