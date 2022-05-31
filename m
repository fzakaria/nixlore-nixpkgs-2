From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0.beta.2.2.2
Date: Tue, 31 May 2022 12:53:11 +0000
Message-ID: <175505.c1142097541@nixpkgs.nixlore.dev>
In-Reply-To: <175505@nixpkgs.nixlore.dev>
References: <175505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175505#issuecomment-1142097541
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to reach out to the creator of Zrythm about a few of these dependencies. `libadwaita` 1.1.2 hasn't been released yet. Also `libpanel`, which has been added, is an alpha library releases at all. I've been working on a PR fixing all of the broken dependencies as well, but a lot of stuff has changed with zrythm recently and I haven't been able to get it to build.
