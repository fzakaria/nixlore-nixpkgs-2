From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flakes devShells recently broke with weird error
Date: Thu, 16 Sep 2021 23:26:06 +0000
Message-ID: <138157.c921330117@nixpkgs.nixlore.dev>
In-Reply-To: <138157@nixpkgs.nixlore.dev>
References: <138157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138157#issuecomment-921330117
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a temporary fix for this issue, which just involves patching Nix (as opposed to patching stdenv and requiring a full rebuild): https://github.com/nix-community/nix-direnv/issues/113#issuecomment-921328351.
