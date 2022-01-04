From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 14:46:51 +0000
Message-ID: <153426.c1004871869@nixpkgs.nixlore.dev>
In-Reply-To: <153426@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#issuecomment-1004871869
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: this PR is using the `audio` group for the `pipewire` user, but according to https://pipewire.org/ (I haven't tested it myself), it also supports video, so maybe we do want to use a dedicated group after all, i.e. `pipewire` like it is done in the upstream unit files?
