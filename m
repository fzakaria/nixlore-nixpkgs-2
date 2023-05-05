From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zstd is pulling gcc as a runtime dependency causing curl package to be bigger than needed
Date: Fri, 05 May 2023 14:49:16 +0000
Message-ID: <229921.c1536375638@nixpkgs.nixlore.dev>
In-Reply-To: <229921@nixpkgs.nixlore.dev>
References: <229921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229921#issuecomment-1536375638
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy only the `out` output depends on libgcc

@clushie 
full gcc isn't being depended on but only the lib output because the pzstd binary depends on libgcc `libgcc_s.so.1 => /nix/store/vaxgqbm6h3zvhpgk9xqqk97hqjp9gzvs-gcc-12.2.0-lib/lib/libgcc_s.so.1`
