From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs say lustrate "won't touch", but it duplicates
Date: Sun, 03 Oct 2021 23:50:01 +0000
Message-ID: <140385.c933052768@nixpkgs.nixlore.dev>
In-Reply-To: <140385@nixpkgs.nixlore.dev>
References: <140385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140385#issuecomment-933052768
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is seems to be the culprit https://github.com/NixOS/nixpkgs/blob/612a8fa189dd1a9499d1c12d2b0d0bc3cf5b8969/nixos/modules/system/boot/stage-1-init.sh#L443
@obadz @elitak
