From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages.staging fails to build
Date: Wed, 11 May 2022 22:11:35 +0000
Message-ID: <170946.c1124341673@nixpkgs.nixlore.dev>
In-Reply-To: <170946@nixpkgs.nixlore.dev>
References: <170946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170946#issuecomment-1124341673
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, great find! That seems like the culprit for sure. The commit I just skipped in my bisect was exhibiting the mingw build issue.
