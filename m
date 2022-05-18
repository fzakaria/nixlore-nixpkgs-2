From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages.staging fails to build
Date: Wed, 18 May 2022 07:19:56 +0000
Message-ID: <170946.c1129659990@nixpkgs.nixlore.dev>
In-Reply-To: <170946@nixpkgs.nixlore.dev>
References: <170946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170946#issuecomment-1129659990
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently wine has its `enableParallelBuilding` attribute set to `false` which allows it to build without issues.
I will make a PR to put it back to `true` after #172617 reaches master and close this issue once that has been merged.
