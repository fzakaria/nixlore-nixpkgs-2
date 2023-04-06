From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Thu, 06 Apr 2023 13:32:44 +0000
Message-ID: <224646.c1499071700@nixpkgs.nixlore.dev>
In-Reply-To: <224646@nixpkgs.nixlore.dev>
References: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1499071700
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge Ah thanks for clearing that up! I'll try out the patch later today 😊

@SpamDoodler It's new, its shiny, I want it 😄. I think https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1498945232 was the insight we needed which explains why our non-local cuda toolchains are so fragile. We should rework our `*_nvptx` toolchains to use this cuda properly. I think this also explains why things didn't work with WSL.
