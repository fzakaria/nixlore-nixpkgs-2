From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 21 Dec 2022 15:07:32 +0000
Message-ID: <207109.c1361454538@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1361454538
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use the hip from nixos-unstable and tell me if it still gives you that error?
Looking through my PRs concerning the ROCm packages I can't find anything that could cause this aside from possibly #206421, and that's not in master yet.
Also try using hip from staging (#206421) if you can, see if that works.
From what I can see, you're using a docker container and that should have it's own hip, which may be the problem instead of nixpkg's hip.
