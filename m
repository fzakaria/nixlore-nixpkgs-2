From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 7.0.0 -> 7.3.0
Date: Thu, 27 May 2021 22:00:07 +0000
Message-ID: <121965.c849970287@nixpkgs.nixlore.dev>
In-Reply-To: <121965@nixpkgs.nixlore.dev>
References: <121965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121965#issuecomment-849970287
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's because the nixops-libvirtd plugin uses poetry and the lockfile uses an outdated python-libvirtd bindings. I would like to resume my usage of nixops-libvirtd and can fix it + add a flake. I've contributed to it in the past as shown by the open PRs https://github.com/nix-community/nixops-libvirtd . I think the current maintainers dont necessarily have the time to deal with that so if possible I would like to request merging rights on that repo too.
