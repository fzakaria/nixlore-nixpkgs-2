From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: split tex output for use with texlive.combine
Date: Tue, 08 Aug 2023 03:45:51 +0000
Message-ID: <247359.r1566422602@nixpkgs.nixlore.dev>
In-Reply-To: <247359@nixpkgs.nixlore.dev>
References: <247359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247359#pullrequestreview-1566422602
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, what I should test is:

1. `nix-shell -p 'texlive.combine { inherit (texlive) scheme-small; inherit R; }'`
2. Steps to reproduce in https://github.com/NixOS/nixpkgs/issues/21952

right? I have not yet succeeded but I have some minor suggestions.
