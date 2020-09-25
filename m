From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Fri, 25 Sep 2020 23:12:42 +0000
Message-ID: <91674.c699207915@nixpkgs.nixlore.dev>
In-Reply-To: <91674@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#issuecomment-699207915
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sohalt I'm also using an AMD graphics card (Radeon RX 590) and I haven't run into this issue with Zyn-Fusion, but I've seen this issue before on blender. I fixed it by using the same nixpkgs for NixOS that I used to build blender. I assume there are some ABI incompatibilities with AMD OpenGL drivers between different versions?

I'm sure you would be able to get it to work if you used my [NUR](https://github.com/nix-community/NUR) package instead: `nur.repos.metadark.zyn-fusion`.
