From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 20 Nov 2023 18:09:02 +0000
Message-ID: <186462.r1740391339@nixpkgs.nixlore.dev>
In-Reply-To: <186462@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#pullrequestreview-1740391339
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me in general, with some nitpicks:

- The patch for `ucscGenomeBrowser/kent` should be vendored, since it's not merged into the upstream repo.
 - For the addition to `perlPackages.BioBigFile` please use that as prefix, like `perlPackages.BioBigFile: init at 1.07`
 - The commit "Addressing reviewer change" does not comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md). Please amend the relevant changes to the to other commits.
