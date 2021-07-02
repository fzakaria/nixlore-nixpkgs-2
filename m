From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.pkg: init at 5.3.0
Date: Fri, 02 Jul 2021 10:49:35 +0000
Message-ID: <128967.c872906454@nixpkgs.nixlore.dev>
In-Reply-To: <128967@nixpkgs.nixlore.dev>
References: <128967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128967#issuecomment-872906454
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was this commit that caused the change for bitwarden/cli: https://github.com/bitwarden/jslib/commit/1016bbfb9eb28c220de8d2ab86d1f2757328f254 It resulted in a new directory `jslib/common` which didn't exist before.

So I think node2nix is struggling to build bitwarden now.

If there's a way to bring vercel/pkg without attempting to update bitwarden, then this PR could be used, and somebody else has to fix `@bitwarden/cli`.
