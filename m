From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Sat, 02 Oct 2021 13:54:11 +0000
Message-ID: <138407.c932756008@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-932756008
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we maybe limit the number of package versions (i.e. lines) in the frozen set? Maybe we only pin version for packages which are not broken (i.e. have hydraPlatforms != [])?

This is a good suggestion, I'll try dabbling with this.
