From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim derivation failing on Darwin after libstdc++ dependency is added
Date: Wed, 30 Mar 2022 23:46:36 +0000
Message-ID: <156806.c1083789131@nixpkgs.nixlore.dev>
In-Reply-To: <156806@nixpkgs.nixlore.dev>
References: <156806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156806#issuecomment-1083789131
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is an extensive discussion in https://github.com/NixOS/nixpkgs/pull/147658 . The current ldflags is problematic even on linux (you just have to use clang). I plan to remove it in https://github.com/NixOS/nixpkgs/pull/166162
