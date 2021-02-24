From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Wed, 24 Feb 2021 17:44:42 +0000
Message-ID: <114031.r597755002@nixpkgs.nixlore.dev>
In-Reply-To: <114031@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#pullrequestreview-597755002
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I had to add a `sourceRoot = ".";` to `0ad/data.nix` to make this work. Also, did you check whether this version of 0ad builds with gcc10? The stdenv was set to gcc9 manually when the default changed because 0.0.23 didn't with build with 10, but I would assume that that isn't the case for 0.0.24.
