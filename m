From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 07:38:02 +0000
Message-ID: <172736.c1125749077@nixpkgs.nixlore.dev>
In-Reply-To: <172736@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#issuecomment-1125749077
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be sad for this to be incompatible with module system based images. What's the highest priority here, ease of use or an accurate reflection of the build sandbox?

Module based images: the second half of the example in this PR description packaged as a `dockerTools` function: https://github.com/NixOS/nixpkgs/pull/148456
