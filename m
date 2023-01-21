From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deprecate docbook options
Date: Sat, 21 Jan 2023 01:04:53 +0000
Message-ID: <210917.c1399111026@nixpkgs.nixlore.dev>
In-Reply-To: <210917@nixpkgs.nixlore.dev>
References: <210917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210917#issuecomment-1399111026
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite possible not to see the build logs, especially with the experimental but popular CLI's default of showing only the progress bar. Would it be possible to put a marker file in the documentation build output, so that the activation script can relay the warning?
Something like `warning: This configuration contains option documentation in docbook. Support for docbook is deprecated and will be removed after NixOS 23.05. See nix-store --read-log ${builtins.unsafeDiscardStringContext doc.drvPath}`
