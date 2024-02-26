From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Mon, 26 Feb 2024 17:18:26 +0000
Message-ID: <254369.c1964687716@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-1964687716
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `builtins.fromYaml` (NixOS/nix#7340) gets merged, would it be possible to use the hashes from `yarn.lock` directly and get rid of other sort of vendor hashs?
