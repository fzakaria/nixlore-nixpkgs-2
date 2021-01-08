From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.32.0 -> 1.32.1
Date: Fri, 08 Jan 2021 08:45:28 +0000
Message-ID: <108708.c756629394@nixpkgs.nixlore.dev>
In-Reply-To: <108708@nixpkgs.nixlore.dev>
References: <108708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108708#issuecomment-756629394
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while I agree it's better to split `name` into `pname` and `version`, I have to admit it's somewhat frustrating to see a bugfix being delayed by comments not directly related to the changes in the PR (that problem was already present on master). IMHO it would have been better to propose that improvement as a separate PR.

anyway, updated and tested `nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test` and `nix-build '<nixpkgs>' -A texinfoInteractive --check` still succeed
