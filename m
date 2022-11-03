From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Thu, 03 Nov 2022 16:26:56 +0000
Message-ID: <186570.c1302363131@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1302363131
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this going to work with splitting the builds

no, conan would do all the fetching and building, so it does not use nixpkgs

> will be stuck with one giant build that includes cura and all its dependencies at once?

yes but ... what is worse?

- some duplication in /nix/store for a package (cura) that only few people need
- wasted programmer time
