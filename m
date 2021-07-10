From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 10 Jul 2021 16:35:30 +0000
Message-ID: <119110.c877665696@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-877665696
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could of course also be implemented a bit differently but what about wrapping `npm` so you don't need the `peertube-env`? As far as I can tell from the documentation `npm` is the only command that needs to be run anyways.
My implementation would be https://github.com/mohe2015/nixpkgs/commit/79c8e88b3820160288c4fb21d5545820ca654146 wrapping can be done differently of course.

Also we should probably add some minimal documentation to tell that this is possible.
