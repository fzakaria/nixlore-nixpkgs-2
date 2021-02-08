From: "PixelyIon" <PixelyIon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages.{stable,beta,canary,dev}: Fix LLDB debugger
Date: Mon, 08 Feb 2021 00:16:46 +0000
Message-ID: <112349.r585100858@nixpkgs.nixlore.dev>
In-Reply-To: <112349@nixpkgs.nixlore.dev>
References: <112349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112349#pullrequestreview-585100858
X-GitHub-Login: PixelyIon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No issues with the Android Studio debugger after applying this PR, it correctly finds all the libraries it needs.

Result of `nixpkgs-review pr 112349` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- android-studio
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev

Reviewed-by: PixelyIon <PixelyIon@users.noreply.github.com>
