From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Mon, 01 Feb 2021 05:10:22 +0000
Message-ID: <107440.c770568926@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#issuecomment-770568926
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pitching in, are you talking about this? https://gitlab.com/transumption/mix-to-nix
Just to be sure, fetchMix will only be a step in the buildMix process to ensure you have consistent dependencies.
First fetch the dependencies then build it.
With rust there are many ways to build a rust project, but at least it seems that the process is the same, first fetch cargo deps then build the project.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/default.nix
Open to suggestions here.
