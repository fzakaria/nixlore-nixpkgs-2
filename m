From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.65.0 -> 1.66.0
Date: Fri, 23 Dec 2022 18:54:04 +0000
Message-ID: <206270.c1364191623@nixpkgs.nixlore.dev>
In-Reply-To: <206270@nixpkgs.nixlore.dev>
References: <206270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206270#issuecomment-1364191623
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense to me as well, we just need to keep an eye on the packages that don't use buildRustPackage as they might still depend on an older version of libc

IIUC removing libiconv from buildRustPackage should also work, would just require a lot more work and we might as well wait a little longer for packages to update their dependencies
