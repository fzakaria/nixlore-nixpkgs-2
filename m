From: "ck3mp3r" <ck3mp3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding ability to set image architecture when creating OCI images using DockerTools
Date: Thu, 08 Dec 2022 22:24:01 +0000
Message-ID: <201902.c1343453664@nixpkgs.nixlore.dev>
In-Reply-To: <201902@nixpkgs.nixlore.dev>
References: <201902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201902#issuecomment-1343453664
X-GitHub-Login: ck3mp3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did a preliminary test on the nixos/nix x86 docker image (pulling with --paltform x86_64 and rosetta helping here) and when I run the docker-tools tests they execute. So, it seems the tests only run when on x86 architecture... not ideal.
On darwin they at least bail because the linux assertion fails...
