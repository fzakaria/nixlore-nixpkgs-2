From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.dhallDirectoryToNix: add function to turn a directory of Dhall files into Nix
Date: Fri, 12 Nov 2021 05:37:51 +0000
Message-ID: <144076.c966834598@nixpkgs.nixlore.dev>
In-Reply-To: <144076@nixpkgs.nixlore.dev>
References: <144076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144076#issuecomment-966834598
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriel439 This PR should be ready for review, but it uses `dhall-to-nixpkgs directory --fixed-output-derivations`, so we may not want to merge this PR until there is a release of `dhall-to-nixpkgs` that includes the `--fixed-output-derivations` flag.
