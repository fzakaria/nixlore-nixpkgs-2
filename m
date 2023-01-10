From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 10 Jan 2023 07:50:57 +0000
Message-ID: <208379.c1376856549@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1376856549
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benneti I've added an option to `julia2nix` to generate a function. I've also added options to generate a `flake.nix` or `shell.nix` and make it easy to spawn a Julia with packages. Before merging this PR, the `nixpkgs` reference in those files will have to be modified to point to this branch.
