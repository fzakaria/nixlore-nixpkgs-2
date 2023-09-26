From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: init at 0.4.4
Date: Tue, 26 Sep 2023 06:31:37 +0000
Message-ID: <257357.r1643417782@nixpkgs.nixlore.dev>
In-Reply-To: <257357@nixpkgs.nixlore.dev>
References: <257357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257357#pullrequestreview-1643417782
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution!

As per the new process, please move this file to the new by-name hierarchy:
`pkgs/by-name/sl/slurm-cli/package.nix`

Also in the future, please test the PRs before opening, it makes the review process much smoother :) You can do this, in this case, by running `nix-build -A slurm-cli` in the root of your clone.

Finally, we would need an additional commit prior to your current one, adding yourself as a maintainer (see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions):

> When adding yourself as maintainer, in the same pull request, make a separate commit with the message `maintainers: add <handle>`. Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/maintainers/README.md) for details.
