From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 16:54:37 +0000
Message-ID: <99956.c705697355@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705697355
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've finally finished iterating all packages, not necessarily building all, but the remaining work I see to be done is:

1. Figure out why jack packages were affected - a big number of the unmarked packages in the list above is packages affected only by jack.
2. Consider removing the override for qutebrowser.
3. Fix an override for:
   - cadence
   - qgis
4. Squash `fixup!` commits.

I could use some help with (1). I'm not sure about (2), and for (3) I'm not sure whether to use [this](https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705019945) version of the override, or the known one currently used for qutebrowser.
