From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.10 -> 0.11
Date: Fri, 07 Aug 2020 13:27:51 +0000
Message-ID: <94857.r463311297@nixpkgs.nixlore.dev>
In-Reply-To: <94857@nixpkgs.nixlore.dev>
References: <94857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94857#pullrequestreview-463311297
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds locally
* [x] Minimally tested all updates. Got segmentation faults, but that's probably because I'm testing on WSL vs NixOS, but version numbers showed correctly.

Minor issue: the following error showed for the ``discord-canary`` attribute when launching: 
```
./result-2/bin/DiscordCanary: error while loading shared libraries: libdrm.so.2: cannot open shared object file: No such file or directory. 
```
Not sure if the cause is WSL, or if the Nix derivation will need changed in future to reference an external library.

NOTE: this doesn't build properly with ``nix-review``, so tested by checking out the PR & building.

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
