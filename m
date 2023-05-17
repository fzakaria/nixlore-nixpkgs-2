From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Wed, 17 May 2023 12:43:25 +0000
Message-ID: <232414.c1551324924@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#issuecomment-1551324924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These kinds of changes cause rebuild of most packages.  That's very expensive; way too much for just a CI.  I could set up a separate jobset on hydra.nixos.org for this, so that it can get somewhat stabilized before merging.  That is, assuming there's consensus that this is the way to go.
