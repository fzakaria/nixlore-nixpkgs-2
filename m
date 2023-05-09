From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Tue, 09 May 2023 07:57:05 +0000
Message-ID: <224646.c1539635483@nixpkgs.nixlore.dev>
In-Reply-To: <224646@nixpkgs.nixlore.dev>
References: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1539635483
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember if this was fixed by https://github.com/NixOS/nixpkgs/pull/224986 or somewhere else, but I don't observe the libstdc++ error on master anymore. A decision on forcefully including `$ORIGIN` in Runpaths was made in https://github.com/NixOS/nixpkgs/pull/226038, but may be reverted in future. Tracking the rest in https://github.com/NixOS/nixpkgs/issues/226165
