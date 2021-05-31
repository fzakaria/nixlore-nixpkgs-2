From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Mon, 31 May 2021 12:13:06 +0000
Message-ID: <124887.c851448998@nixpkgs.nixlore.dev>
In-Reply-To: <124887@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#issuecomment-851448998
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am quite unhappy that this merged without a ping, and despite my objections in another PR. I think my concerns are valid, and I feel you have ignored them.

Throwing this many jobs to that architecture with such little experience of building at that scale is, I feel, a bit rude and puts me in a hard position. Doing it without ofborg evaluation time support is also quite concerning, as demonstrated by the immediate problems this PR has caused.

I feel a disrespected and devalued. I would like this PR reverted for now, and I propose a separate jobset to build aarch64-darwin in the supportedSystems argument for now.
