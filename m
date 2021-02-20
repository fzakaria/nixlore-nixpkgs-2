From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bee and bee-clef systemd units contain unpatched paths
Date: Sat, 20 Feb 2021 13:37:43 +0000
Message-ID: <113697.c782658792@nixpkgs.nixlore.dev>
In-Reply-To: <113697@nixpkgs.nixlore.dev>
References: <113697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113697#issuecomment-782658792
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should not install the `.service` files in the `bee-clef` derivation as it has limited usefulness anyways (as we have a proper module for it).
