From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Wed, 02 Jun 2021 02:27:45 +0000
Message-ID: <124961.c852663972@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-852663972
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, allowing passing nix attrs would be much nicer. So the blocker here is that there's no easy way to convert nix expr into TOML. But I'm not sure what's going on here - why do we have to re-generate lock files in vendor dir? What are they used for? Is https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-851779687 true?
