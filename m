From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 26 Sep 2020 22:21:56 +0000
Message-ID: <98734.rc495501252@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.4c42246cf911@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.4c42246cf911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495501252
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
> @@ -19,14 +19,14 @@

About how to structure commits (I'm making this a line comment to have a separate thread for this topic):

See the bullet point about formatting commit messages [in the contributing guideline](https://github.com/NixOS/nixpkgs/blob/c06610e8de948291fba846ff06945e30d35cb455/.github/CONTRIBUTING.md#submitting-changes), which says to format them like "package name: old version -> new version".

Also, from the manual:

> Commit names of Python libraries should reflect that they are Python libraries, so write for example pythonPackages.numpy: 1.11 -> 1.12.
> https://nixos.org/manual/nixpkgs/stable/#contributing



So I'd...

* Split the commit up into three, with each commit dealing with a single package
* Format commit messages like "pythonPackages.beaker: 1.10.1 -> 1.11.0"

(See also: my comment about moving the zerobin package outside of python-modules, as moving in that direction can mean reverting the updates to other packages)
