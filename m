From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.adguardhome has wrong platform attribute
Date: Sun, 21 Feb 2021 13:37:21 +0000
Message-ID: <113900.c782859525@nixpkgs.nixlore.dev>
In-Reply-To: <113900@nixpkgs.nixlore.dev>
References: <113900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113900#issuecomment-782859525
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will try to get it [built from source](https://github.com/AdguardTeam/AdGuardHome) instead of pulling a pre-compiled binary, but I'm not sure whether I'll get this solved.

EDIT: Okay, that looks to be above my packaging skills, as the project consists of both a node component and a golang component, so it's nontrivial to package.

An intermediate solution might be to use the architecture to determine the download URL, but that would make the src (and thus the hash) depend on the architecture. The downloads for different architectures [can be found here](https://github.com/AdguardTeam/AdGuardHome/wiki/Getting-Started#installation).
