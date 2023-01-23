From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baloo on plasma5 indexes /nix and exclude list is not preserved
Date: Mon, 23 Jan 2023 13:53:28 +0000
Message-ID: <99120.c1400387998@nixpkgs.nixlore.dev>
In-Reply-To: <99120@nixpkgs.nixlore.dev>
References: <99120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99120#issuecomment-1400387998
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-1382846343

> did some grepping and found that there's a defaultFolderExcludeFilters in the baloo source https://github.com/KDE/plasma-desktop/blob/d450e5605f4a5b2bf08054fe316b440400e5b3d7/kcms/baloo/fileexcludefilters.cpp#L68-L94

> don't know if it accepts `/nix/store` or just `store`
