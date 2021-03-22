From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 22 Mar 2021 10:23:05 +0000
Message-ID: <105910.c803950195@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-803950195
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, not sure if this is the best place to ask, but I personally would love it if `nixos-rebuild` could implement the following

- (Part of this PR, if I got it right) `--generation {generation number}`
- `--system {path to system closure}`: Switch to a certain system closure, instead of a generation. This would allow one to run the bulid process themselves without `nixos-rebuild`, and just letting `nixos-rebuild` handle the switching part. This can be implemented by just replacing `--switch-generation {generation number}` with `--set {system closure}` in the `nix-env` invocation, so I hope this isn't a big problem. It's a bit tricky to do manually now, as you have seen, and it could be useful in automated scripts.
