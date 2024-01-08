From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: 2023.02.27.00 -> 2024.01.08.00
Date: Mon, 08 Jan 2024 16:30:56 +0000
Message-ID: <258942.r1809554637@nixpkgs.nixlore.dev>
In-Reply-To: <258942@nixpkgs.nixlore.dev>
References: <258942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258942#pullrequestreview-1809554637
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package builds successfully on x64-linux :+1: 

However, `nixpkgs-review pr --print-result 258942` fails with an error message related to:

`error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "filemagic" at /tmp/pr-258942/nixpkgs/pkgs/development/python-modules/jira/default.nix:5'`

It doesn't look like the issue stems from this PR though.
