From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris / wine: takes forever to compile
Date: Wed, 17 Jun 2020 19:47:34 +0000
Message-ID: <90668.c645585629@nixpkgs.nixlore.dev>
In-Reply-To: <90668@nixpkgs.nixlore.dev>
References: <90668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90668#issuecomment-645585629
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is more likely to be an issue with where your channel is pointed. try updating with `nix-channel --update`, as @vcunat said, i was able to quests all packages from cache as well. Even on master, I only had to build the `lutris` python package.
