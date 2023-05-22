From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Mon, 22 May 2023 16:11:28 +0000
Message-ID: <233439.c1557513415@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1557513415
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given https://github.com/NixOS/nixpkgs/pull/146515 is unmerged and references changes to the NixOS module logic for some paths, this can have consequences we would need to stabilize during the beta.

To cite Sandro:
> I don't think we should squeeze in such a change last minute. There are probably more packages which need some adjustment and having that change a few months in unstable will probably reveal most of them. Especially DEs which heavily rely on XDG* shoulnd't break.

I am not in favor of this change **being merged in the next hours**, stabilization cost is too high in my opinion.

I am available in https://matrix.to/#/#nixos-release-management:nixos.org to discuss this further.
