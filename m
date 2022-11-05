From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Sat, 05 Nov 2022 23:04:44 +0000
Message-ID: <195473.c1304659714@nixpkgs.nixlore.dev>
In-Reply-To: <195473@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#issuecomment-1304659714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 all I did as part of this PR was move the contents from `default.nix` to `linux.nix`, what do you think about fixing these issues in a different PR to keep this one focused?

GitHub has no support for displaying moved hunks like the git cli so unless I compare the lines one by one I do not know that. Fine for me but the wrapper condition needs to be less awkward between Linux and Darwin. Let me create a PR that removes the wrapper.
