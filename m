From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudnn: 8.3.0 -> 8.3.2
Date: Thu, 17 Mar 2022 11:38:40 +0000
Message-ID: <164338.c1070822572@nixpkgs.nixlore.dev>
In-Reply-To: <164338@nixpkgs.nixlore.dev>
References: <164338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164338#issuecomment-1070822572
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some package set maintainers may complain about the effort it takes to update and validate urls and hashes, but I think `mkSrc` is a step in good direction. This is because we can follow up with discarding this confusing `cudnn_${cudnn-ver}_cudatoolkit_${cuda-ver}` pattern and instead have a single overridable `cudnn` that chooses the sources and does all the checks
