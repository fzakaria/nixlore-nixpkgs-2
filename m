From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidsoap: use youtube-dl from PATH
Date: Mon, 12 Dec 2022 08:21:09 +0000
Message-ID: <205655.r1213069527@nixpkgs.nixlore.dev>
In-Reply-To: <205655@nixpkgs.nixlore.dev>
References: <205655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205655#pullrequestreview-1213069527
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure this is the way. Having to install multiple packages to use a package fully doesn't feel very nix-y.

liquidsoap also doesn't take very long to build.

Can liquidsoap use yt-dlp instead of youtube-dl?

I'd do something like this instead and let the user decide whether they want youtube-dl.
