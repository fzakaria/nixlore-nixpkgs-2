From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: enable automatic plugins registration
Date: Sat, 09 Sep 2023 14:28:42 +0000
Message-ID: <254250.c1712524722@nixpkgs.nixlore.dev>
In-Reply-To: <254250@nixpkgs.nixlore.dev>
References: <254250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254250#issuecomment-1712524722
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada What do you think about this approach? An alternative is to add a `nushell.withPlugins` through `passthru` like here: https://github.com/viraptor/nixpkgs/commit/de0ff8509361dbf4c4bfa726a6988da2877e9164
