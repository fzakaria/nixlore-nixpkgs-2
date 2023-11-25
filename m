From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Sat, 25 Nov 2023 06:34:37 +0000
Message-ID: <244591.c1826231088@nixpkgs.nixlore.dev>
In-Reply-To: <244591@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#issuecomment-1826231088
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How... How did that manage to happen. Wild. 

Dev edition doesn't allow sideloading by default, so it won't work with `wrapFirefox` for extensions as is. A PR to add a sideloading-supported version of dev edition would be a good idea.
