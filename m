From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Sun, 01 Jan 2023 10:10:20 +0000
Message-ID: <208379.c1368406098@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1368406098
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you pass one or more package names to `julia2nix`, it looks up and prints out the definitions for all required dependencies (recursively). No need for manual lookup. In addition behind the scenes it uses `Pkg` to makes sure that all the listed package versions are compatible with each other.
