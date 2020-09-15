From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php build with cliSupport = false fails
Date: Tue, 15 Sep 2020 19:32:44 +0000
Message-ID: <97382.c692931772@nixpkgs.nixlore.dev>
In-Reply-To: <97382@nixpkgs.nixlore.dev>
References: <97382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97382#issuecomment-692931772
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is probably what you want: `nix-build -E 'with import <nixpkgs> {}; php.override { cliSupport = true; fpmSupport = false; cgiSupport = false; embedSupport = true; apxs2Support = false; }'`

@aanderse yes this is what I do use. I guess my point was that maybe the function can throw an error if incompatible options are selected.
