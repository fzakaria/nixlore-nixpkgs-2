From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: re-enable checkPhase
Date: Thu, 28 Apr 2022 18:45:23 +0000
Message-ID: <170770.c1112543786@nixpkgs.nixlore.dev>
In-Reply-To: <170770@nixpkgs.nixlore.dev>
References: <170770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170770#issuecomment-1112543786
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to try and micro-optimize this when building this will require a full rebuild of 5K+ packages anyway? I trust the upstream maintainers to know which tests are useful for their software.
