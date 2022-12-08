From: "ck3mp3r" <ck3mp3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding ability to set image architecture when creating OCI images using DockerTools
Date: Thu, 08 Dec 2022 19:05:07 +0000
Message-ID: <201902.c1343198269@nixpkgs.nixlore.dev>
In-Reply-To: <201902@nixpkgs.nixlore.dev>
References: <201902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201902#issuecomment-1343198269
X-GitHub-Login: ck3mp3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I've run `nix-build . -A nixosTests.docker-tools` on a virtual machine and no failing output whatsoever. I cannot reproduce the failure ofborg is getting on x86... I've run `nix-build . -A nixosTests.login` as per documentation to ensure tests are actually running, no problem there.

According to ofborg the aarch64 run succeeds...
