From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Fri, 17 Sep 2021 11:15:34 +0000
Message-ID: <133807.c921714639@nixpkgs.nixlore.dev>
In-Reply-To: <133807@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#issuecomment-921714639
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.generators.toYAML` returns a string, so we'd need to use ifd to “port” the change done here which is banned in nixpkgs.

I fear long-term we'll need a pure nix yaml implementation (big yikes) or yaml builtins anyways.
