From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "river: refactor"
Date: Sun, 02 May 2021 20:17:32 +0000
Message-ID: <121405.c830865702@nixpkgs.nixlore.dev>
In-Reply-To: <121405@nixpkgs.nixlore.dev>
References: <121405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121405#issuecomment-830865702
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand, there is another way to make the expression more nixy: use `phases = [ "unpackPhase" "installPhase" ];`.

specific phases are discouraged, as phases such as "fixupPhase" still help with nixification (patching shebangs, etc). or at the very least, you should be including `patchPhase` and `fixupPhase`.
