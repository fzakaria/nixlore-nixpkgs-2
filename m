From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: Drop the package
Date: Mon, 25 Jan 2021 20:11:02 +0000
Message-ID: <110384.r575769153@nixpkgs.nixlore.dev>
In-Reply-To: <110384@nixpkgs.nixlore.dev>
References: <110384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110384#pullrequestreview-575769153
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If it has known vulnerabilities, then it should be labeled as `meta.knownVulnerabilities`. This is not a reason to remove a package which is present on all major distros https://repology.org/project/procmail/versions . The comment in all-packages.nix expresses how procmail belongs to those superseded, but still traditional utils that should be kept as long as they compile.
