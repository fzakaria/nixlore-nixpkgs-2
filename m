From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjust recent attribute deprecations
Date: Wed, 12 Oct 2022 22:09:00 +0000
Message-ID: <195702.c1276784692@nixpkgs.nixlore.dev>
In-Reply-To: <195702@nixpkgs.nixlore.dev>
References: <195702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195702#issuecomment-1276784692
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aliases file cannot use warnings so I made the removal script just convert them to throws and then remove https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/remove-old-aliases.py


> IIRC usually such attempts failed on the fact that the warnings were too difficult to avoid in cases like nix-env -qa

https://github.com/NixOS/nixpkgs/pull/161146#issuecomment-1057181220
