From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Nix cannot be install without `libcrypto.so.1.1` in the environment
Date: Sat, 19 Sep 2020 20:52:59 +0000
Message-ID: <98286.c695354963@nixpkgs.nixlore.dev>
In-Reply-To: <98286@nixpkgs.nixlore.dev>
References: <98286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98286#issuecomment-695354963
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you check that 
* LD_LIBRARY_PATH is empty 
* ldd on nix only reports libs in the nix store ?
