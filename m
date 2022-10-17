From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix shellcheck SC2148 and SC1008
Date: Mon, 17 Oct 2022 13:53:01 +0000
Message-ID: <146601.c1280898454@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601#issuecomment-1280898454
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#!@runtimeShell@ Allow to resolve bash at build time. So for wrapper I would prefer using that. For independant script that will not be rebuild `/usr/bin/env bash` seem better because it choose bash at runtime. `#!/usr/bin/env nix-shell` with `--pure` is even better because it show explicitly dependencies of a script but require more work to use this style so just usign env is fine if you only need tools in stdenv like sed/find/cat/cd/mv/...
