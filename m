From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Fri, 08 Apr 2022 14:16:42 +0000
Message-ID: <140774.c1092909664@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1092909664
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hexagonal-sun The default version is definitely 9.0.2, you seem to be using the (stale) `nixpkgs` flake instead of the local checkout you updated.
