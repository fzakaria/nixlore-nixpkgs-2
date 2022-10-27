From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperfine: add runtime dependency on bash.out
Date: Thu, 27 Oct 2022 05:26:02 +0000
Message-ID: <197531.c1293013697@nixpkgs.nixlore.dev>
In-Reply-To: <197531@nixpkgs.nixlore.dev>
References: <197531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197531#issuecomment-1293013697
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has [matthewbauer/nix-bundle#15](https://github.com/matthewbauer/nix-bundle/issues/15) been fixed?

Not as far as I know but that issue is about the bundle itself requiring the host to have certain executables in place while here this is a case of hyperfine needing `sh` to run but not declaring the dependency, right?
